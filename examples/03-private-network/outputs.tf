output "network_cidr" {
  description = "The private network's IPv4 range."
  value       = data.vpsgb_network.private.cidr
}

output "servers_on_network" {
  description = "Servers with an address on it."
  value       = data.vpsgb_network.private.server_ids
}
