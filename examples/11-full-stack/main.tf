locals {
  ssh_public_key = trimspace(file(pathexpand(var.ssh_public_key_path)))

  servers = {
    web = { plan = var.web_plan }
    db  = { plan = var.db_plan }
  }
}

resource "vpsgb_server" "this" {
  for_each = local.servers

  name           = "${var.name}-${each.key}"
  plan           = each.value.plan
  image          = var.image
  ssh_public_key = local.ssh_public_key
  tags           = { app = var.name, role = each.key }
  on_destroy     = var.on_destroy
}

resource "vpsgb_order_ready" "server" {
  for_each = local.servers

  id      = vpsgb_server.this[each.key].id
  timeout = "2h"
}

# The private network exists once the first server is built.
data "vpsgb_network" "private" {
  depends_on = [vpsgb_order_ready.server]
}

resource "vpsgb_server_firewall" "web" {
  server_id = vpsgb_order_ready.server["web"].id

  dynamic "rule" {
    for_each = { "22" = "SSH", "80" = "HTTP", "443" = "HTTPS" }

    content {
      protocol    = "tcp"
      port        = rule.key
      sources     = var.admin_cidrs
      description = rule.value
    }
  }
}

resource "vpsgb_server_firewall" "db" {
  server_id = vpsgb_order_ready.server["db"].id

  rule {
    protocol    = "tcp"
    port        = "5432"
    sources     = [data.vpsgb_network.private.cidr]
    description = "PostgreSQL from the private network"
  }
}

resource "vpsgb_public_ip" "web" {
  server_id  = vpsgb_order_ready.server["web"].id
  on_destroy = var.on_destroy
}

resource "vpsgb_object_storage" "uploads" {
  plan       = var.storage_plan
  on_destroy = var.on_destroy
}

resource "vpsgb_order_ready" "uploads" {
  id      = vpsgb_object_storage.uploads.id
  timeout = "2h"
}

resource "vpsgb_object_storage_access_key" "web" {
  description = "${var.name} web"
  depends_on  = [vpsgb_order_ready.uploads]
}
