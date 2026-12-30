output "web_public_address" {
  description = "Null until the address is paid for and attached. Run terraform apply again to refresh it."
  value       = vpsgb_public_ip.web.address
}

output "private_network" {
  description = "The private network's IPv4 range."
  value       = data.vpsgb_network.private.cidr
}

output "storage_access_key_id" {
  value = vpsgb_object_storage_access_key.web.access_key_id
}

output "storage_secret_access_key" {
  value     = vpsgb_object_storage_access_key.web.secret_access_key
  sensitive = true
}
