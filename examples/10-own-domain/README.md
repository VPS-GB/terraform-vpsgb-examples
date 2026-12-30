# Your own domain on a server without its own IPv4

A server without a public IPv4 address can still serve your own domain to IPv4
visitors, through the shared front door. The front door passes traffic straight
to the server's IPv6 address, and the server keeps its own TLS certificate.

The API cannot add the domain yet. This example orders the server and prints the
DNS records. You add the domain in the control panel.

## Run it

```sh
export VPSGB_TOKEN=...   # from https://www.vpsgb.co.uk/api-tokens
terraform init
terraform plan
terraform apply
```

## Order of steps

1. Apply, and wait for the server.
2. On the server's **Networking** page, open ports 80 and 443 to everyone on
   IPv6. Under **Your own domains**, add the domain.
3. Set `front_door_ipv4` and `verification_token` from that page, and apply again
   to print all three records.
4. Create the records with your DNS provider, then press **Check** on the page.
5. Set up a web server and a certificate for the domain on the server.

Each server includes five domains.

## Cost and destroy

This orders something paid. `terraform plan` shows the price, and the apply
orders at exactly that price or not at all. `terraform destroy` fails until you
set `on_destroy = "cancel"` and apply it first.
