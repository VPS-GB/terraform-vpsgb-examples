# Load balancer with a public address

A load balancer and a public IPv4 address for it.

## Run it

```sh
export VPSGB_TOKEN=...   # from https://www.vpsgb.co.uk/api-tokens
terraform init
terraform plan
terraform apply
```

## Listeners and targets

The API can only read these for now. Add them on the load balancer's page in the
control panel.

## Cost and destroy

This orders something paid. `terraform plan` shows the price, and the apply
orders at exactly that price or not at all. `terraform destroy` fails until you
set `on_destroy = "cancel"` and apply it first.
