output "server_id" {
  description = "The order reference, used by import and the data sources."
  value       = vpsgb_server.web.id
}

# Read after the wait, so the addresses are filled in on the first apply.
data "vpsgb_server" "web" {
  id = vpsgb_order_ready.web.id
}

output "ipv6" {
  description = "The server's IPv6 address."
  value       = data.vpsgb_server.web.ipv6
}

output "ipv4" {
  description = "The server's private IPv4 address."
  value       = data.vpsgb_server.web.ipv4
}
