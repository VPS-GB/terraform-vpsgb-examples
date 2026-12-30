data "vpsgb_regions" "all" {}

data "vpsgb_server_plans" "all" {}

data "vpsgb_server_images" "all" {}

# Pick a plan by size instead of by code.
data "vpsgb_server_plan" "app" {
  min_vcpu       = var.min_vcpu
  min_memory_mb  = var.min_memory_mb
  orderable_only = true
  cheapest       = true
}
