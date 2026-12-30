data "vpsgb_game_titles" "games" {
  category = "games"
}

resource "vpsgb_game_server" "world" {
  name       = var.name
  title      = var.title
  plan       = var.plan
  on_destroy = var.on_destroy

  lifecycle {
    precondition {
      condition     = contains([for t in data.vpsgb_game_titles.games.titles : t.code if t.orderable], var.title)
      error_message = "That title cannot be ordered today. See the orderable_titles output."
    }
  }
}
