output "regions" {
  value = [for r in data.vpsgb_regions.all.regions : r.id]
}

output "server_plans" {
  description = "Plans you can order today, in GBP a month."
  value       = { for p in data.vpsgb_server_plans.all.plans : p.code => p.price.amount if p.orderable && p.price != null }
}

output "server_images" {
  value = [for i in data.vpsgb_server_images.all.images : i.code if i.orderable]
}

output "cheapest_match" {
  description = "The cheapest plan with at least that much."
  value       = data.vpsgb_server_plan.app.code
}
