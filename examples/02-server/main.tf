resource "vpsgb_server" "web" {
  name           = "web-1"
  plan           = var.plan
  image          = var.image
  ssh_public_key = trimspace(file(pathexpand(var.ssh_public_key_path)))
  tags           = { env = "example" }
  on_destroy     = var.on_destroy
}

# Ordering returns at once. This waits until the server is running, which can
# take in payment and review.
resource "vpsgb_order_ready" "web" {
  id      = vpsgb_server.web.id
  timeout = "2h"
}

resource "vpsgb_server_firewall" "web" {
  server_id = vpsgb_order_ready.web.id

  rule {
    protocol    = "tcp"
    port        = "22"
    sources     = var.admin_cidrs
    description = "SSH from my network"
  }
}
