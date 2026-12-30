output "account" {
  description = "The account the token belongs to."
  value       = data.vpsgb_account.me
  sensitive   = true
}

output "cheapest_plan" {
  description = "The cheapest server plan you can order today."
  value       = "${data.vpsgb_server_plan.cheapest.code}: ${data.vpsgb_server_plan.cheapest.price.amount} GBP a month"
}
