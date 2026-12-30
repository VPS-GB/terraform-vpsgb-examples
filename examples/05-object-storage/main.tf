# An account has one object storage subscription.
resource "vpsgb_object_storage" "media" {
  plan       = var.plan
  on_destroy = var.on_destroy
}

resource "vpsgb_order_ready" "media" {
  id      = vpsgb_object_storage.media.id
  timeout = "2h"
}

# Keys are free. The secret is shown once, so Terraform keeps it in state.
resource "vpsgb_object_storage_access_key" "app" {
  description = "app"
  depends_on  = [vpsgb_order_ready.media]
}

data "vpsgb_object_storage" "media" {
  depends_on = [vpsgb_order_ready.media]
}
