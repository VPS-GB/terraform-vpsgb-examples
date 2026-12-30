output "dns_records" {
  description = "Create these with your DNS provider. A null value is one you have not filled in yet."
  value = {
    "AAAA ${var.domain}"              = data.vpsgb_server.site.ipv6
    "A ${var.domain}"                 = var.front_door_ipv4
    "TXT _vpsgb-verify.${var.domain}" = var.verification_token == null ? null : "vpsgb-verify=${var.verification_token}"
  }
}
