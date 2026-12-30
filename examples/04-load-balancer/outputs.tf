output "load_balancer_id" {
  description = "The load balancer's order reference."
  value       = vpsgb_load_balancer.front.id
}

output "public_address" {
  description = "Null until the address is paid for and attached. Run terraform apply again to refresh it."
  value       = vpsgb_public_ip.front.address
}
