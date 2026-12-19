# CLIENT_SETUP — per-client runbook

Every client site from this template follows the same path; the only variable
is risk. Pick a scenario:

- **Scenario A — greenfield domain** (no live traffic, no live mail):
  one-shot Terraform apply. No staging, no imports, no HSTS exposure.
- **Scenario B — live-site takeover** (existing DNS, live mail — the
  SignatureConstruction.co path): staged applies. DNS flips can gap HTTPS
  under HSTS, and mail records must be **adopted, never recreated**. Follow
  the order exactly.

---

## 0. Per-client code edits (both scenarios)

Do these before the first deploy. `corepack pnpm install && corepack pnpm dev`
must render the site with no dead references after each edit.

| What | Where |
|---|---|
| Package name | `package.json` `name` (then `corepack pnpm install` to rewrite the lock) |
| Logo / nav / footer | `components/SiteChrome.vue` — TODO markers inline |
| GA4 | `components/SiteChrome.vue` — paste the client's gtag snippet into `gaScript`. Never carry old Universal Analytics forward. |
| JSON-LD | `components/SiteChrome.vue` — fill `schema` (LocalBusiness subtype, name, address, phone, logo, url) |
| Pages | `pages/index.vue` + new pages; add nav links in `SiteChrome.vue` |
| Design CSS | `assets/css/main.css` (placeholder) + fonts/images |
| Redirects | `public/_redirects` — per-client rules, keep the `!` force flag |
| robots.txt / sitemap.xml / verification files | regenerate per client into `public/` |
| Contact form | Netlify Forms pattern below — forms vary per client, so nothing is pre-shipped |
| Uptime monitor | `infra/uptimerobot.tf` (managed, 5-min HTTP check of the apex URL) — needs `TF_VAR_uptimerobot_api_key` in `infra/.env`. Free-plan UptimeRobot accounts have no alert contacts — leave `uptimerobot_alert_contacts` unset (dashboard + status page only; see Lessons). Accounts with contacts pass IDs via client.tfvars. After the first apply creates it, add the monitor id to the shared Webango status page — see the Lessons section |

Terraform values — **required, no defaults** (`terraform plan` fails fast
without them): `domain`, `site_slug`, `netlify_team_slug`. Put them in
`infra/client.tfvars` (gitignored via `infra/*.tfvars`) or pass `-var` flags.
Optional: `mail` (MX + SPF object), `extra_dns_records` (verification CNAMEs
etc. — declare them here instead of hand-editing the zone).

```hcl
# infra/client.tfvars
domain           = "newclient.com"
site_slug        = "newclient"            # app.netlify.com/sites/<slug>
netlify_team_slug = "your-team"           # app.netlify.com/teams/<slug>

mail = {                                    # omit entirely for greenfield
  mx = [
    { content = "mx.zoho.com",  priority = 10 },
    { content = "mx2.zoho.com", priority = 20 },
    { content = "mx3.zoho.com", priority = 30 },
  ]
  spf = "v=spf1 include:zohomail.com ~all"
}

extra_dns_records = [
  { name = "zbnewclient", type = "CNAME", content = "verify.zoho.com" },
]
```

## 1. API tokens (both scenarios)

1. **Netlify PAT** — app.netlify.com → avatar → **User settings →
   Applications** → Personal access tokens → New access token.
   (PATs are account-wide; shown once.)
2. **Cloudflare token** — dash.cloudflare.com → **My Profile → API
   Tokens** → Create Token → **"Edit zone DNS"** template → scope to the
   client's zone. Keeps the Zone:Read the zone data source needs.

```bash
cp infra/.env.example infra/.env   # fill in, then:
chmod 600 infra/.env
set -a; source infra/.env; set +a
```

Smoke test the Cloudflare token:

```bash
curl -H "Authorization: Bearer $CLOUDFLARE_API_TOKEN" \
  "https://api.cloudflare.com/client/v4/zones?name=$DOMAIN"
# → "success":true with one zone result
```

---

## Private repo? Deploy key (both scenarios)

Client repos are often private, and the default "Import from GitHub"
flow clones them via the owner's personal Git OAuth grant. A Netlify
**deploy key** replaces that: repo-scoped, read-only, revocable, no
GitHub identity involved. Terraform mints the key
(`netlify_deploy_key`); attachment is a one-time manual step — the
netlify provider cannot manage repo linkage (verified against the
0.4.x schema: no repo/deploy_key fields on
`netlify_site_build_settings`).

1. `terraform apply` mints the key. Safe to target early — it has no
   dependencies: `terraform apply -target=netlify_deploy_key.site`.
2. GitHub: repo → **Settings → Deploy keys → Add deploy key** — paste
   `terraform output -raw netlify_deploy_key_public_key` — leave
   **Allow write access** OFF.
3. Attach as the site's clone credential (replaces the OAuth linkage):

   ```bash
   SITE_ID=$(terraform output -raw netlify_site_id)
   curl -X PATCH -H "Authorization: Bearer $NETLIFY_API_TOKEN" \
     -H "Content-Type: application/json" \
     "https://api.netlify.com/api/v1/sites/$SITE_ID" \
     -d '{
       "repo_url": "git@github.com:OWNER/REPO.git",
       "repo_branch": "main",
       "cmd": "pnpm install --frozen-lockfile && pnpm generate && cp dist/404/index.html dist/404.html",
       "dir": "dist",
       "deploy_key_id": "'"$(terraform output -raw netlify_deploy_key_id)"'"
     }'
   ```

4. Trigger a deploy and confirm cloning works via the key. Only then
   consider removing the repo from your Netlify GitHub App / OAuth
   grants.

Recovery: a recreated key (state loss, deliberate destroy) must be
re-added on GitHub **and** re-attached on the site — builds fail with
repo permission errors until both are done.

---

## Scenario A — greenfield domain

No live traffic or mail to protect → no staging, no imports, one apply.

1. Push the client repo to GitHub, then Netlify UI: **Add new site →
   Import an existing project** (the API cannot do the Git OAuth handshake).
   Note the site slug — slugs are account-global; if taken, pick another,
   the custom domain hides it entirely.
2. Push content; confirm the deploy builds and serves on
   `<slug>.netlify.app`.
3. `cd infra && terraform init && terraform plan -var-file=client.tfvars`
   Expect exactly: `netlify_site_domain_settings` + apex/www CNAMEs created,
   plus `mail`/`extra_dns_records` if set.
4. `terraform apply -var-file=client.tfvars` — one shot.
5. Netlify UI: Domain management should go green and provision Let's
   Encrypt for both hostnames (a few minutes; nudge with **"Verify DNS
   configuration"** if slow).
6. Verify: `https://DOMAIN` serves 200 directly, and
    `https://www.DOMAIN` → 301 → `https://DOMAIN`. Valid certs on both,
    then the forms steps below.

---

## Scenario B — live-site takeover

The zone is live: DNS is proxied at the old origin, mail is running, and
the site may be HSTS-preloaded (every hostname must serve valid HTTPS
throughout the flip). Staged applies, in this order:

1. **Netlify site**: UI → Add new site → Import an existing project; note
   the slug. Push content; confirm deploy on `<slug>.netlify.app` (pages,
   404, redirects).
2. **Tokens** → `infra/.env` (`chmod 600`) → `set -a; source; set +a`
   (see §1).
3. **`cd infra && terraform init`, then inventory the existing zone before
   touching anything**:

   ```bash
   ZONE_ID=$(curl -s -H "Authorization: Bearer $CLOUDFLARE_API_TOKEN" \
     "https://api.cloudflare.com/client/v4/zones?name=$DOMAIN" | jq -r '.result[0].id')

   curl -s -H "Authorization: Bearer $CLOUDFLARE_API_TOKEN" \
     "https://api.cloudflare.com/client/v4/zones/$ZONE_ID/dns_records?per_page=100" \
     | jq '.result[] | {id,type,name,content,proxied,priority}'
   ```

   **Import** the live apex, www, and MX records — adopt, never recreate,
   mail records:

   ```bash
   terraform import 'cloudflare_dns_record.apex' $ZONE_ID/<apex_record_id>
   terraform import 'cloudflare_dns_record.www'  $ZONE_ID/<www_record_id>
   terraform import 'cloudflare_dns_record.mx["10-mx.zoho.com"]' $ZONE_ID/<mx1_record_id>
   # ...one per MX, keyed "<priority>-<content>"
   ```

   The first `terraform plan -var-file=client.tfvars` should show exactly:
   apex/www flip to grey-cloud CNAMEs at Netlify, MX no-op, SPF add.
   Anything else = records you didn't know about — reconcile before
   applying.
4. **Staged apply #1 — zero traffic impact**:
   `terraform apply -var-file=client.tfvars -target=netlify_site_domain_settings.site -target='cloudflare_dns_record.mx' -target=cloudflare_dns_record.spf`
   (domain settings attach, mail adopted, SPF added; nothing routes yet).
5. **Staged apply #2 — flip `www` only**:
   `terraform apply -var-file=client.tfvars -target=cloudflare_dns_record.www`
   Then **immediately click "Check DNS configuration"** in the Netlify
   dashboard (Domain management) — this is the HSTS-gap closer. Poll the
   cert until it covers both hostnames:

   ```bash
   while ! echo | openssl s_client -servername www.$DOMAIN -connect www.$DOMAIN:443 2>/dev/null \
       | openssl x509 -noout -ext subjectAltName | grep -q "DNS:$DOMAIN"; do
     echo "cert not ready, waiting..."; sleep 30
   done
   ```
6. **Flip the apex atomically.** Terraform would destroy+recreate the
   record on the A→CNAME type flip — a DNS gap. Cloudflare's `PUT` flips
   the record in place:

   ```bash
   APEX_ID=<apex_record_id from step 3>
   curl -X PUT "https://api.cloudflare.com/client/v4/zones/$ZONE_ID/dns_records/$APEX_ID" \
     -H "Authorization: Bearer $CLOUDFLARE_API_TOKEN" \
     -H "Content-Type: application/json" \
     -d "{\"type\":\"CNAME\",\"name\":\"$DOMAIN\",\"content\":\"apex-loadbalancer.netlify.com\",\"ttl\":300,\"proxied\":false}"

   terraform refresh
   terraform plan -var-file=client.tfvars   # must be clean
   ```
7. **Forms** — see the next section (detection, fresh deploy, test,
   notification).
8. **Full apply** — now a plain `terraform apply -var-file=client.tfvars`
   completes the remaining resources (`netlify_site_build_settings`:
   production branch = `main`) and the plan must stay clean.
9. **Post-cutover**:
   - decommission the old origin once traffic drains (TTL 300 → minutes);
     rollback stays possible by re-PUTting the old record values.
   - clean legacy mailer CNAMEs from the zone (declare them as
     `extra_dns_records` or delete in the dashboard).
   - delete test submissions from the Forms dashboard.
   - carry over SEO verification files (robots.txt, sitemap.xml,
     BingSiteAuth.xml, google*.html, mail-provider verify dirs) into
     `public/`.

---

## Netlify Forms (both scenarios)

The markup pattern (not pre-shipped — forms vary per client):

```html
<form name="contact" method="POST" data-netlify="true" netlify-honeypot="firstnametrap">
  <input type="hidden" name="form-name" value="contact" />
  <input name="firstnametrap" ...hidden honeypot field... />
  <!-- fields... -->
</form>
```

POST the fields to the page URL as `application/x-www-form-urlencoded`
with `form-name=contact` included (AJAX submit works; the hidden input
covers no-JS). Then:

1. **Confirm Forms detection is enabled** in the dashboard
   (Forms is on by default, but check).
2. **Trigger a fresh production deploy** — detection registers on build,
   not retroactively. API-triggered redeploys stall; push to the
   Git-connected branch.
3. Test from the production domain:

   ```bash
   # Apex is the primary domain — POST directly to it. (curl will not
   # follow the www -> apex 301 as a POST.)
   curl -X POST -d "form-name=contact&name=Forms+Test&email=test@example.com&message=Cutover+test" \
      https://$DOMAIN/
   ```

4. **Confirm the notification recipient with the client**, then:

   ```bash
   SITE_ID=$(terraform output -raw netlify_site_id)
   curl -X POST "https://api.netlify.com/api/v1/sites/$SITE_ID/notifications" \
     -H "Authorization: Bearer $NETLIFY_API_TOKEN" \
     -H "Content-Type: application/json" \
     -d '{"type":"email","event":"new_submission","email":"<confirmed-recipient>"}'
   ```

Submissions land in the Forms dashboard either way — nothing is lost
while the recipient is unconfirmed.

**Forms pricing depends on account age**: legacy accounts (joined before
2025-09-04) get 100 verified submissions/site/month free; credit-based
accounts get unlimited. Meter counts verified submissions only.

---

## Lessons (baked into this template — don't undo them)

- **One apex record only, never an A record, never `99.83.190.102`** (not a
  Netlify IP; breaks TLS — a recurring AI-generated trap). The apex is a
  CNAME to `apex-loadbalancer.netlify.com`, flattened by Cloudflare.
- **Grey cloud (`proxied = false`) is mandatory** on apex/www — the
  Cloudflare proxy breaks Netlify cert provisioning, atomic deploys, and
  analytics.
- **No AAAA records** on apex/www — Netlify's LB has no IPv6; leftovers
  break cert provisioning.
- **MX records are adopted, not recreated** — imported, `prevent_destroy`.
- **Type flips on live records** use the atomic Cloudflare `PUT` +
  `terraform refresh` (step B6) — Terraform replacement would gap DNS.
- **Staged record flips + the "Verify DNS configuration" button** are the
  HSTS-gap closers; both hostnames must point at Netlify before the cert
  panel leaves "Waiting on DNS propagation".
- **Nitro's `netlify-static` preset writes `dist/_redirects` +
  `dist/netlify.toml`, which override root-config redirects** — per-client
  redirects live in `public/_redirects` with the `!` force flag.
- **Netlify's v1 API is a stale facade** — `repo_url` reads null for
  Git-linked sites; trust `deploys`/`forms` endpoints + dashboard ground
  truth.
- **Forms detection needs enable + a fresh deploy** — correct markup alone
  in earlier deploys does not register the form.
- **Provider versions are exact pins and upgrades are deliberate** —
  `infra/versions.tf` pins exact provider versions, `infra/.terraform.lock.hcl`
  is committed, and CI runs `terraform init -lockfile=readonly` so nothing
  upgrades or drifts automatically. Never run `terraform init -upgrade`
  casually; bump the pin + refresh the lock file together in a reviewed
  change. Context: HCSEC-2026-64 (Dec 2026) — HashiCorp's CI was
  compromised with release-signing credentials at risk. The third-party
  providers used here (netlify/cloudflare/uptimerobot) were out of scope
  of that incident, but the discipline is cheap and applies everywhere.
  The GitHub Actions in the validate workflow are pinned to commit SHAs
  for the same reason.
- **The shared status page has exactly one terraform owner** — free-plan
  UptimeRobot allows one PSP, and it can only live in one state.
  Webango's page (PSP 297934) is managed from `michaelborn.me-nuxt`'s
  infra. Putting a new client on it: after this repo's first apply, copy
  the created monitor id into `monitor_ids` there and apply. Do NOT add
  an `uptimerobot_psp` resource to client repos — every instantiation
  would fight over the same page.
- **UptimeRobot free plans gate two monitor features — test the first
  apply against the real account early** — free-tier accounts cannot
  pin monitor regions (`region_data`: API 403, code 009-030 "Choosing
  where your monitor runs from is not available on your current plan")
  and have no alert contacts (dashboard contact management is paid, and
  the v2 API refuses to create email contacts). The template therefore
  defaults `uptimerobot_monitor_regions` and `uptimerobot_alert_contacts`
  to empty and passes paid-only extras via variables. Free-plan sites
  get a dashboard + status-page monitor with no push alerts.
