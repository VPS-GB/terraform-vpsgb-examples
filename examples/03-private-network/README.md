# Private network

Your servers share a private network, made with your first server. The API reads
it but cannot create or change one, so this example looks it up and opens a
database port to that network only.

## Run it

```sh
export VPSGB_TOKEN=...   # from https://www.vpsgb.co.uk/api-tokens
terraform init
terraform plan
terraform apply
```

The account needs at least one built server.

The rules are authoritative. If the server already has rules of its own, the
apply stops and lists them rather than deleting them.
