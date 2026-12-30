resource "vpsgb_server" "site" {
  name           = "site-1"
  plan           = var.plan
  image          = var.image
  ssh_public_key = trimspace(file(pathexpand(var.ssh_public_key_path)))
  tags           = { env = "example" }
  on_destroy     = var.on_destroy
}

# Ordering returns at once. This waits until the server is running, which can
# take in payment and review.
resource "vpsgb_order_ready" "site" {
  id      = vpsgb_server.site.id
  timeout = "2h"
}

data "vpsgb_server" "site" {
  id = vpsgb_order_ready.site.id
}
