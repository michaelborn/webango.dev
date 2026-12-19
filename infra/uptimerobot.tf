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

  # Region pinning is a paid feature (free plan: API 403, code 009-030
  # "Choosing where your monitor runs from is not available on your
  # current plan") — null (unset) unless explicitly configured, in
  # which case UptimeRobot picks the region.
  region_data = length(var.uptimerobot_monitor_regions) > 0 ? { regions = var.uptimerobot_monitor_regions } : null

  # v2 alert-contact assignment. Free-plan accounts have no v2 contacts
  # (dashboard alert-contact management is paid-only, and the API
  # refuses to create email contacts: "email alert contacts cannot be
  # created via this API"), so this defaults to [] — the monitor then
  # reports via dashboard + shared status page only, no push alerts.
  # Accounts with contacts: pass IDs via uptimerobot_alert_contacts.
  assigned_alert_contacts = var.uptimerobot_alert_contacts
}

# AFTER the first apply creates the monitor: put it on the shared Webango
# status page (https://stats.uptimerobot.com/lR3ELs1BZ6, PSP 297934).
# That page is owned by ONE terraform state — michaelborn.me-nuxt's infra
# — so do NOT add an uptimerobot_psp resource here (every client repo
# managing it would fight over monitor_ids). Instead, paste the new
# monitor id into monitor_ids in michaelborn.me-nuxt's
# infra/uptimerobot.tf and apply there. See CLIENT_SETUP.md.
