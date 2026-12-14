terraform {
  required_version = ">= 1.8"

  # Exact pins (not ~> ranges): provider upgrades must be a deliberate,
  # reviewed change — bump the pin here and re-run `terraform init` to
  # refresh .terraform.lock.hcl (committed). Never `terraform init
  # -upgrade`. Context: HCSEC-2026-64 (Dec 2026) HashiCorp CI compromise.
  # The netlify/cloudflare providers are third-party and were out of scope
  # of that incident; the discipline applies regardless.
  required_providers {
    netlify = {
      source  = "netlify/netlify"
      version = "0.4.4"
    }
    cloudflare = {
      source  = "cloudflare/cloudflare"
      version = "5.29.0"
    }
    uptimerobot = {
      source  = "uptimerobot/uptimerobot"
      version = "1.15.0"
    }
  }
}
