# 5-minute HTTP monitor for the production apex. follow_redirections
# covers the apex -> www 301 hop, so the whole redirect chain is checked.
resource "uptimerobot_monitor" "www" {
  name     = var.domain
  type     = "HTTP"
  url      = "https://${var.domain}"
  interval = 300
  timeout  = 30

  check_ssl_errors    = true
  follow_redirections = true

  region_data = {
    regions = ["eu"]
  }

  # Webango account notification contacts. Using a different UptimeRobot
  # account? Replace these with your alert contact ids (dashboard, My
  # Settings, Alert Contacts).
  assigned_alert_contacts = [
    {
      alert_contact_id = "2616059"
      threshold        = 0
      recurrence       = 0
    },
    {
      alert_contact_id = "5193039"
      threshold        = 0
      recurrence       = 0
    },
  ]
}

# AFTER the first apply creates the monitor: put it on the shared Webango
# status page (https://stats.uptimerobot.com/lR3ELs1BZ6, PSP 297934).
# That page is owned by ONE terraform state — michaelborn.me-nuxt's infra
# — so do NOT add an uptimerobot_psp resource here (every client repo
# managing it would fight over monitor_ids). Instead, paste the new
# monitor id into monitor_ids in michaelborn.me-nuxt's
# infra/uptimerobot.tf and apply there. See CLIENT_SETUP.md.
