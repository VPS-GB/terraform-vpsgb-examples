# Terraform examples for VPS GB

Working examples for the [VPS GB](https://www.vpsgb.co.uk) Terraform provider.
Each folder stands alone: copy one, set its variables and run it.

**Status: beta.** The
[provider](https://github.com/VPS-GB/terraform-provider-vpsgb) is not on the
Terraform Registry yet, so build it from source for now. Names can still change.

| Example | What it shows |
|---|---|
| [01-quick-start](examples/01-quick-start/) | Quick start |
| [02-server](examples/02-server/) | Server with an SSH key, a firewall and IPv6 |
| [03-private-network](examples/03-private-network/) | Private network |
| [04-load-balancer](examples/04-load-balancer/) | Load balancer with a public address |
| [05-object-storage](examples/05-object-storage/) | Object storage |
| [06-public-ip](examples/06-public-ip/) | Public IPv4 address with reverse DNS |
| [07-certificate](examples/07-certificate/) | TLS certificate |
| [08-managed-service](examples/08-managed-service/) | Managed monitoring |
| [09-game-server](examples/09-game-server/) | Game server |
| [10-own-domain](examples/10-own-domain/) | Your own domain on a server without its own IPv4 |
| [11-full-stack](examples/11-full-stack/) | Full stack |
| [12-lookups](examples/12-lookups/) | Look up regions, plans and images |

## Before you start

1. Install Terraform 1.14 or later.
2. Create a token at <https://www.vpsgb.co.uk/api-tokens>. Tokens always expire
   (7 days by default) and have only the scopes you choose.
3. Put it in the environment, never in a file: `export VPSGB_TOKEN=...`

## Money

Most of these examples order something paid. `terraform plan` shows the price
first. A destroy fails by default, so nothing paid ends by accident: set
`on_destroy = "cancel"` and apply before you destroy.

## Checking the examples

`scripts/validate.sh <provider source folder>` builds the provider, then runs
`terraform fmt -check` and `terraform validate` on every example. It needs Go,
and orders nothing.

## Licence

[Mozilla Public License 2.0](LICENSE).
