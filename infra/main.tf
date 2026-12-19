locals {
  www = "www.${var.domain}"
}

data "netlify_site" "site" {
  name = var.site_slug
}

# Private-repo clone credential: repo-scoped, read-only, revocable —
# no Git OAuth grant to the owner's GitHub identity. Apply mints the key;
# add the output (see outputs.tf) to the repo's GitHub Deploy Keys, then
# attach it as the site's repo credential in place of the OAuth linkage.
# Recreating the key requires re-attaching on the site.
resource "netlify_deploy_key" "site" {}

resource "netlify_site_domain_settings" "site" {
  site_id        = data.netlify_site.site.id
  custom_domain  = var.domain
  domain_aliases = [local.www]

  lifecycle {
    prevent_destroy = true
  }
}

resource "netlify_site_build_settings" "site" {
  site_id           = data.netlify_site.site.id
  build_command     = "pnpm install --frozen-lockfile && pnpm generate && cp dist/404/index.html dist/404.html"
  publish_directory = "dist"
  production_branch = "main"
}

data "cloudflare_zone" "site" {
  filter = {
    name = var.domain
  }
}

resource "cloudflare_dns_record" "apex" {
  zone_id = data.cloudflare_zone.site.id
  name    = var.domain
  type    = "CNAME"
  content = "apex-loadbalancer.netlify.com"
  ttl     = 300
  proxied = false
}

resource "cloudflare_dns_record" "www" {
  zone_id = data.cloudflare_zone.site.id
  name    = local.www
  type    = "CNAME"
  content = "${var.site_slug}.netlify.app"
  ttl     = 300
  proxied = false
}

resource "cloudflare_dns_record" "mx" {
  for_each = { for r in (var.mail != null ? var.mail.mx : []) : "${r.priority}-${r.content}" => r }

  zone_id  = data.cloudflare_zone.site.id
  name     = var.domain
  type     = "MX"
  content  = each.value.content
  priority = each.value.priority
  ttl      = 1

  lifecycle {
    prevent_destroy = true
  }
}

resource "cloudflare_dns_record" "spf" {
  count = var.mail != null && var.mail.spf != null ? 1 : 0

  zone_id = data.cloudflare_zone.site.id
  name    = var.domain
  type    = "TXT"
  content = var.mail.spf
  ttl     = 300
}

resource "cloudflare_dns_record" "extra" {
  for_each = { for r in var.extra_dns_records : "${r.type}-${r.name}-${r.content}" => r }

  zone_id  = data.cloudflare_zone.site.id
  name     = each.value.name
  type     = each.value.type
  content  = each.value.content
  ttl      = each.value.ttl
  proxied  = each.value.proxied
  priority = each.value.priority
}
