resource "vpsgb_managed_service" "monitoring" {
  plan          = "monitoring"
  quantity      = var.hosts
  options       = { telemetry = var.telemetry }
  company_name  = var.company_name
  contact_name  = var.contact_name
  contact_email = var.contact_email
  on_destroy    = var.on_destroy
}
