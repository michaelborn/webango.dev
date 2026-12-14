provider "netlify" {
  default_team_slug = var.netlify_team_slug
}

provider "cloudflare" {}

provider "uptimerobot" {
  api_key = var.uptimerobot_api_key
}
