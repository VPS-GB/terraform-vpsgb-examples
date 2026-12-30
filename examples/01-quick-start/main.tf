data "vpsgb_account" "me" {}

data "vpsgb_server_plan" "cheapest" {
  orderable_only = true
  cheapest       = true
}
