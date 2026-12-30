# Server with an SSH key, a firewall and IPv6

One server with your SSH key. Every server gets an IPv6 address. Its own
firewall rules allow SSH from your ranges only, on top of the account firewall.

## Run it

```sh
export VPSGB_TOKEN=...   # from https://www.vpsgb.co.uk/api-tokens
terraform init
terraform plan
terraform apply
```

## Opening a port to everyone

The API does not accept `0.0.0.0/0` as a firewall source yet, and it manages
IPv4 rules only. To open a port to the whole internet, or to add an IPv6 rule,
use the server's **Networking** page in the control panel.

## Cost and destroy

This orders something paid. `terraform plan` shows the price, and the apply
orders at exactly that price or not at all. `terraform destroy` fails until you
set `on_destroy = "cancel"` and apply it first.
