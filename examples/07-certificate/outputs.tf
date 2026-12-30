output "validation" {
  description = "The DNS record to create. Null until the invoice is paid."
  value       = vpsgb_certificate.site.validation
}

output "certificate_pem" {
  description = "The certificate and its chain, once issued."
  value       = vpsgb_certificate.site.certificate_pem == null ? null : join("\n", compact([vpsgb_certificate.site.certificate_pem, vpsgb_certificate.site.chain_pem]))
}

output "private_key_pem" {
  value     = tls_private_key.site.private_key_pem
  sensitive = true
}
