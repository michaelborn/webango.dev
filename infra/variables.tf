variable "netlify_team_slug" {
  description = "Netlify team slug, from the dashboard URL (app.netlify.com/teams/<slug>)"
  type        = string
}

variable "uptimerobot_api_key" {
  description = "UptimeRobot main API key — dashboard, My Settings, API section"
  type        = string
  sensitive   = true
}

variable "uptimerobot_alert_contacts" {
  description = "Alert contacts assigned to the uptime monitor. Free-plan accounts have none (leave empty) — the monitor reports via dashboard and the shared status page. Accounts with dashboard-created contacts: e.g. [{ alert_contact_id = \"12345678\", threshold = 0, recurrence = 0 }]"
  type = list(object({
    alert_contact_id = string
    threshold         = optional(number, 0)
    recurrence        = optional(number, 0)
  }))
  default = []
}

variable "uptimerobot_monitor_regions" {
  description = "Monitor execution regions — PAID PLANS ONLY (free plan gets API 403, code 009-030). Leave empty on free plans and UptimeRobot picks. Paid example: [\"eu\"]"
  type        = list(string)
  default     = []
}

variable "site_slug" {
  description = "Netlify site slug (app.netlify.com/sites/<slug>)"
  type        = string
}

variable "domain" {
  description = "Root domain, e.g. \"newclient.com\""
  type        = string
}

variable "mail" {
  description = "Mail provider records created/adopted in the zone. null = no mail managed (greenfield). Zoho example: { mx = [{ content = \"mx.zoho.com\", priority = 10 }, { content = \"mx2.zoho.com\", priority = 20 }, { content = \"mx3.zoho.com\", priority = 30 }], spf = \"v=spf1 include:zohomail.com ~all\" }"
  type = object({
    mx = list(object({
      content  = string
      priority = number
    }))
    spf = optional(string)
  })
  default = null
}

variable "extra_dns_records" {
  description = "Client-specific DNS records (e.g. provider verification CNAMEs) managed by Terraform"
  type = list(object({
    name     = string
    type     = string
    content  = string
    ttl      = optional(number, 300)
    proxied  = optional(bool, false)
    priority = optional(number)
  }))
  default = []
}
