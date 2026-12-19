# Webango — Design & Build Plan

Working spec for the v1 agency site. Audience: small local businesses —
auto shops, restaurants, contractors, brick-and-mortar shops. Tone:
bright, clean, font-heavy, trustworthy. All copy below is filler to be
rewritten.

## Toolchain

- **Nuxt 3 SSG** (`nuxt generate`, `netlify-static` preset) deployed on
  Netlify — prerendered static HTML works with Netlify Forms detection.
- **Tailwind v4** via `@tailwindcss/vite` plugin; design tokens defined
  with `@theme` in `assets/css/main.css`.
- **pnpm** instead of npm. Also a security win: pnpm blocks dependency
  lifecycle scripts by default (the one deliberate exception: `esbuild`,
  allowlisted via `allowBuilds` in `pnpm-workspace.yaml` — its script only
  verifies the platform binary).
- **All node/pnpm commands run in Docker** (`node:24-bookworm-slim`,
  matching Netlify's `NODE_VERSION 24`) to keep arbitrary install scripts
  off the host:

  ```bash
  pnpm-docker() {
    docker run --rm -u "$(id -u):$(id -g)" -e HOME=/tmp \
      -e COREPACK_HOME=/app/.docker-cache/corepack \
      -v "$PWD":/app -w /app \
      node:24-bookworm-slim \
      corepack pnpm --store-dir=/app/.docker-cache/pnpm-store "$@"
  }

  pnpm-docker install        # deps
  pnpm-docker generate       # build + prerender
  pnpm-docker dev --host     # local dev (add -p 3000:3000 to docker run)
  ```

  Caches live in `.docker-cache/` inside the repo (gitignored) so the
  Docker daemon and sandboxed shells see the same paths — `/tmp` on the
  host is not shared between the two.
- `package.json` gets a `packageManager` field so corepack/Netlify use the
  same pnpm version. Netlify auto-detects pnpm from `pnpm-lock.yaml`;
  `netlify.toml` build command switches to `pnpm generate ...`.
- Nuxt 3.21 inlines the compiled Tailwind CSS (~17KB) into each
  prerendered page — zero render-blocking requests. Revisit
  `features.inlineStyles` if the stylesheet ever outgrows ~50KB.

## Information architecture

| Page | Purpose |
|---|---|
| `/` Home | Giant banner + about-style intro + 3 service cards + featured case study |
| `/services` Services (single page for now) | 3 anchored sections (web dev / accessibility / custom apps), each with an image + 3-paragraph case study |
| `/contact` Contact | Netlify form + LinkedIn link |

No blog for v1. Services sections are written self-contained so each
graduates cleanly into its own landing page (`/services/web-development`
etc.) with its case studies — no rewrites, just a shared template.

## Layout specs

### Chrome (SiteChrome)

- Slim white top bar: small logo mark + wordmark (left), nav
  Home | Services | Contact (right). Nav uses the display font,
  semibold; active page in brand orange.
- Footer, `grid lg:grid-cols-3` thirds, `py-24` (several hundred px tall):
  1. Logo + one-line tagline
  2. Vertical menu (Home / Services / Contact)
  3. "Get in touch": link to `/contact` + LinkedIn
  - Centered copyright row beneath a top border.
  - Footer background: `brand-tint` warm paper.

### Home banner

- Orange (`brand`) block, `height: 30vh` (min 220px), `overflow: hidden`.
- Centered white "Webango" in Source Sans Pro Bold (700), sized
  `min(28vw, 54vh)`, `line-height: 1`, tight tracking: the word fills
  past the banner width on most screens and its cap height (≈0.72em)
  exceeds 30vh so it bleeds past the top and bottom edges and gets
  clipped — the intended effect. Tweak the `28vw` factor to trade
  between word visibility and size.

### Subpage banner (PageBanner component)

- Orange block, generous vertical padding, white `h1` (≤ 3rem,
  Source Sans Pro Bold/Black) + optional subtitle in white/90.
- Reused on Services, Contact, and 404.

### Body content

- Sections `py-16`–`py-24`, `max-w-6xl` centered container.
- Body font: Helvetica stack, 18px (1.125rem) base, 1.5 line height.
  Headings: Source Sans Pro.

### Case studies (CaseStudy component)

- Image + heading + exactly 3 paragraphs.
- `< 1024px`: stacked, image first.
- `≥ 1024px` (Tailwind `lg`): flex 50/50, image alternating left/right
  via `lg:flex-row` / `lg:flex-row-reverse` on consecutive studies.
- Placeholder art: on-brand SVGs in `public/images/` until real photos
  exist (no external image dependencies).

## Design tokens (Tailwind `@theme`)

| Token | Value | Use |
|---|---|---|
| `--color-brand` | `#E86A00` | Primary orange: banners, buttons, logo, hovers |
| `--color-brand-dark` | `#B85600` | Hover + small-text links (AA on white) |
| `--color-brand-tint` | `#FFF6E9` | Warm paper background (footer, card hovers) |
| `--color-accent` | `#2F9E44` | Green accent: kickers, checkmarks, text selection |
| `--color-accent-dark` | `#237032` | Green for small text (AA on white) |
| `--color-accent-tint` | `#EBFBEE` | Pale green background hints |
| `--font-display` | Source Sans Pro → Helvetica | Headings, nav, banner, buttons |
| `--font-body` | Helvetica, Arial | Body copy |

Contrast notes (the site sells accessibility, so it must pass): white on
`#E86A00` = 3.2:1 — passes WCAG AA for large text (giant banner,
PageBanner headings). Anything smaller in white-on-orange (buttons) is
sized `text-xl font-bold` to qualify as large text. Small orange text
always uses `brand-dark` (4.8:1, AA normal); small green uses
`accent-dark` (5.4:1). Text selection: accent green background, white
foreground. Visible `focus-visible` rings everywhere.

## Fonts

Self-hosted Source Sans Pro (OFL license — free for commercial use),
webfont kit from Font Squirrel, files in `public/fonts/`, `@font-face`
in `main.css` with `font-display: swap`. Weights: 400, 600, 700, 900.
Fallback: Helvetica/Arial. No external font CDN.

## Netlify Forms (contact page)

Prerendered static HTML is scanned at deploy time, so the form just needs
the right attributes in the final HTML:

```html
<form name="contact" method="POST" data-netlify="true" netlify-honeypot="bot-field">
  <input type="hidden" name="form-name" value="contact" />
  <p class="hidden"><label>Leave this field empty: <input name="bot-field" /></label></p>
  <!-- name, email, business (optional), message -->
</form>
```

No `action` → Netlify's default success page for v1; swap to a `/thanks`
route later if wanted.

## Assets to create

- `public/favicon.svg` — orange rounded square, white W.
- `public/images/case-web.svg`, `case-accessibility.svg`,
  `case-app.svg` — 4:3 abstract on-brand placeholders (800×600).
- `public/fonts/source-sans-pro-*.woff2` — four weights.

## Open items (fill in as content lands)

- [ ] Real copy everywhere (all filler now)
- [x] LinkedIn URL — `michaeltheborn`
- [ ] Contact email address (or decide form-only)
- [ ] Service area / "Serving …" line for local-SEO trust signals
- [ ] GA4 measurement ID (SiteChrome has the schema slot; add gtag then)
- [ ] og:image + favicons set (ico/png fallbacks)
- [ ] Per-service landing pages v2 + real case studies with client photos
- [ ] Netlify form → `/thanks` redirect + spam review after first submissions
- [x] pnpm pinned: `pnpm@12.30.1` in `packageManager`
- [ ] Verify Netlify form detection on the first real deploy (check the
      Forms tab in the Netlify UI after deploy)
- [ ] Private repo: `terraform apply` mints the deploy key → add
      `netlify_deploy_key_public_key` to GitHub Deploy Keys (read-only) →
      PATCH the site with `netlify_deploy_key_id` per CLIENT_SETUP.md →
      confirm a deploy clones via the key, then drop the OAuth repo link
