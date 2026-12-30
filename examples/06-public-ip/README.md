# Public IPv4 address with reverse DNS

A public IPv4 address on a server you already have, and its reverse DNS (PTR)
record. A mail server needs both.

## Run it

```sh
export VPSGB_TOKEN=...   # from https://www.vpsgb.co.uk/api-tokens
terraform init
terraform plan
terraform apply
```

## Order of steps

1. Apply with `server_id` only, and read the `address` output.
2. Create the A record for your hostname with your DNS provider.
3. Set `hostname` and apply again.

Destroying the reverse DNS resource leaves the PTR record as it is, because the
API cannot clear one yet.

## Cost and destroy

This orders something paid. `terraform plan` shows the price, and the apply
orders at exactly that price or not at all. `terraform destroy` fails until you
set `on_destroy = "cancel"` and apply it first.
