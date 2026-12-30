variable "domain" {
  description = "The name on the certificate, for example shop.example.com."
  type        = string
}

variable "product" {
  description = "Certificate product code."
  type        = string
  default     = "ssl-gb-lite-dv"
}
