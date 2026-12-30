# TLS certificate

Creates a private key and a signing request, orders a domain-validated
certificate, and shows the DNS record that proves you own the domain.

## Run it

```sh
export VPSGB_TOKEN=...   # from https://www.vpsgb.co.uk/api-tokens
terraform init
terraform plan
terraform apply
```

## After the apply

Pay the invoice, run `terraform apply` again to see the `validation` record, and
create it with your DNS provider. Once the certificate is issued, another apply
fills in `certificate_pem`.

The private key is in the state file. Keep state in an encrypted backend, or
make the key and CSR yourself and pass only the CSR.

## Cost and destroy

A certificate is paid once for twelve months. `terraform plan` shows the price.
It cannot be cancelled through Terraform: contact support.
