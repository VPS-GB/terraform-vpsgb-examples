# Full stack

A small web application: a web server and a database server on the private
network, a public IPv4 address for the web server, and object storage for
uploads.

```
your network --> web (public IPv4) --> db (private network only)
                  |
                  +--> object storage (S3)
```

## Run it

```sh
export VPSGB_TOKEN=...   # from https://www.vpsgb.co.uk/api-tokens
terraform init
terraform plan
terraform apply
```

This installs no software: use cloud-init, Ansible or your own scripts.

## Opening a port to everyone

The API does not accept `0.0.0.0/0` as a firewall source yet, and it manages
IPv4 rules only. To open a port to the whole internet, or to add an IPv6 rule,
use the server's **Networking** page in the control panel.

## Cost and destroy

This orders something paid. `terraform plan` shows the price, and the apply
orders at exactly that price or not at all. `terraform destroy` fails until you
set `on_destroy = "cancel"` and apply it first.
