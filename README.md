# Nuxt + Netlify + Terraform Client Starter

GitHub **template repository** for freelance client sites. Each client repo
starts from: a working Nuxt 3 SSG shell, Netlify build config, and
parameterized Terraform (Netlify domains + Cloudflare DNS).

Per-client work = content, design assets, and 3 variable values
(`domain`, `site_slug`, `netlify_team_slug`). Everything else is wired.

[![Netlify Status](https://api.netlify.com/api/v1/badges/<SITE_ID>/deploy-status)](https://app.netlify.com/projects/<SITE_SLUG>/deploys)

## Quick start (per client)

1. GitHub → **Use this template** → name the repo for the client.
2. Clone, `corepack pnpm install`, `corepack pnpm dev` — the placeholder
   site renders. (pnpm via corepack — `packageManager` is pinned in
   `package.json`. Never plain npm: the repo ships `pnpm-lock.yaml`.)
3. Follow [`CLIENT_SETUP.md`](CLIENT_SETUP.md): per-client edits, tokens,
   then greenfield **or** live-takeover Terraform flow.

## What's inside

| Piece | Notes |
|---|---|
| Nuxt 3 SSG | `netlify-static` Nitro preset, crawl-linked prerender, `/404` prerendered |
| `netlify.toml` | `nuxt generate` + the `dist/404.html` copy trick, `publish = "dist"`, Node 24 |
| `public/_redirects` | per-client redirect rules (survives Nitro's publish-dir override) |
| `infra/` | Terraform: Netlify site domains + build settings + private-repo deploy key, Cloudflare apex/www CNAMEs, `mail` records, `extra_dns_records`, UptimeRobot monitor |
| `.github/workflows` | CI: `terraform validate` with a readonly lockfile, SHA-pinned actions |

## Infra

1. Registrar — untouched, no API access needed
2. [Cloudflare DNS](https://dash.cloudflare.com) — apex + www CNAMEs, optional mail, extra records (Terraform)
3. [Netlify hosting](https://app.netlify.com) — site created in the UI once; domains + build settings (Terraform)

`infra/` is variable-driven with **no client defaults** — `terraform plan`
fails fast until `domain` / `site_slug` / `netlify_team_slug` are set. See
[`CLIENT_SETUP.md`](CLIENT_SETUP.md) for the full runbook, including the
live-site takeover path.
