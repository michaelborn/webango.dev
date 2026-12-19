# 5-minute HTTP monitor for the production apex — the primary domain,
# served directly (www 301s to it, no redirect hop to follow).
resource "uptimerobot_monitor" "www" {
  name     = var.domain
  type     = "HTTP"
  url      = "https://${var.domain}"
  interval = 300
  timeout  = 30

  check_ssl_errors    = true
  follow_redirections = true
}

# AFTER the first apply creates the monitor: put it on the shared Webango
# status page (https://stats.uptimerobot.com/lR3ELs1BZ6, PSP 297934).
# That page is owned by ONE terraform state — michaelborn.me-nuxt's infra
# — so do NOT add an uptimerobot_psp resource here (every client repo
# managing it would fight over monitor_ids). Instead, paste the new
# monitor id into monitor_ids in michaelborn.me-nuxt's
# infra/uptimerobot.tf and apply there. See CLIENT_SETUP.md.
