output "address" {
  description = "Create the hostname's A record with this value."
  value       = one([for ip in data.vpsgb_public_ips.active.public_ips : ip.address if ip.id == vpsgb_public_ip.mail.id])
}
