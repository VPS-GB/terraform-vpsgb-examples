output "service_id" {
  description = "The order reference."
  value       = vpsgb_managed_service.monitoring.id
}

output "price" {
  description = "What it costs now and each month."
  value       = vpsgb_managed_service.monitoring.price
}
