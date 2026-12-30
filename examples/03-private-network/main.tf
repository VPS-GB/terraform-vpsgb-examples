data "vpsgb_network" "private" {}

resource "vpsgb_server_firewall" "db" {
  server_id = var.database_server_id

  rule {
    protocol    = "tcp"
    port        = "5432"
    sources     = [data.vpsgb_network.private.cidr]
    description = "PostgreSQL from my private network"
  }
}
