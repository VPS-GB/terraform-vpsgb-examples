resource "vpsgb_load_balancer" "front" {
  name       = "front-1"
  plan       = var.plan
  on_destroy = var.on_destroy
}

resource "vpsgb_order_ready" "front" {
  id      = vpsgb_load_balancer.front.id
  timeout = "2h"
}

# The load balancer must be active before it can have a public address.
resource "vpsgb_public_ip" "front" {
  load_balancer_id = vpsgb_order_ready.front.id
  on_destroy       = var.on_destroy
}
