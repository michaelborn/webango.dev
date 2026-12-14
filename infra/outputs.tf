output "netlify_site_id" {
  value = data.netlify_site.site.id
}

output "cloudflare_zone_id" {
  value = data.cloudflare_zone.site.id
}
