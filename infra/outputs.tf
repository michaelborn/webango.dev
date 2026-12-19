output "netlify_site_id" {
  value = data.netlify_site.site.id
}

output "cloudflare_zone_id" {
  value = data.cloudflare_zone.site.id
}

output "netlify_deploy_key_public_key" {
  value       = netlify_deploy_key.site.public_key
  description = "Add to the GitHub repo's Deploy Keys (read-only), then attach to the Netlify site as the repo credential — `terraform output -raw netlify_deploy_key_public_key`"
}

output "netlify_deploy_key_id" {
  value       = netlify_deploy_key.site.id
  description = "Netlify-side id of the deploy key — used in the site PATCH that attaches it as the clone credential"
}
