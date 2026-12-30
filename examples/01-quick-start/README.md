# Quick start

Checks that the provider and your token work. It reads your account and the
cheapest server plan, and orders nothing.

## Run it

```sh
export VPSGB_TOKEN=...   # from https://www.vpsgb.co.uk/api-tokens
terraform init
terraform plan
terraform apply
```

To see the account, run `terraform output account`.
