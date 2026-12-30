output "orderable_titles" {
  description = "Games that can be ordered today, with the memory they need in MB."
  value       = { for t in data.vpsgb_game_titles.games.titles : t.code => t.min_memory_mb if t.orderable }
}

output "connect_address" {
  description = "Where players connect, once it has an address."
  value       = vpsgb_game_server.world.connect_address
}
