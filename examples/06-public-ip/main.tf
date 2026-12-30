resource "vpsgb_public_ip" "mail" {
  server_id  = var.server_id
  on_destroy = var.on_destroy
}

resource "vpsgb_order_ready" "mail_ip" {
  id      = vpsgb_public_ip.mail.id
  timeout = "2h"
}

# The hostname's A record must already point at the address, so this is off for
# the first apply.
resource "vpsgb_public_ip_reverse_dns" "mail" {
  count = var.hostname == null ? 0 : 1

  public_ip_id = vpsgb_order_ready.mail_ip.id
  hostname     = var.hostname
}

data "vpsgb_public_ips" "active" {
  status     = "active"
  depends_on = [vpsgb_order_ready.mail_ip]
}
