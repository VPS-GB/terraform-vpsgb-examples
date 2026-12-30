resource "tls_private_key" "site" {
  algorithm = "RSA"
  rsa_bits  = 2048
}

resource "tls_cert_request" "site" {
  private_key_pem = tls_private_key.site.private_key_pem

  subject {
    common_name = var.domain
  }
}

resource "vpsgb_certificate" "site" {
  product           = var.product
  common_name       = var.domain
  csr               = tls_cert_request.site.cert_request_pem
  validation_method = "dns_cname"
}
