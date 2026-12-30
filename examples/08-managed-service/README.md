# Managed monitoring

Managed monitoring for a number of hosts. You can change the quantity later, and
the plan shows the new monthly price.

## Run it

```sh
export VPSGB_TOKEN=...   # from https://www.vpsgb.co.uk/api-tokens
terraform init
terraform plan
terraform apply
```

A managed service has 30 days' notice when you cancel it.

## Cost and destroy

This orders something paid. `terraform plan` shows the price, and the apply
orders at exactly that price or not at all. `terraform destroy` fails until you
set `on_destroy = "cancel"` and apply it first.
