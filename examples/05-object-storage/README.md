# Object storage

An S3-compatible object storage subscription and an access key for it.

## Run it

```sh
export VPSGB_TOKEN=...   # from https://www.vpsgb.co.uk/api-tokens
terraform init
terraform plan
terraform apply
```

## Buckets

Create buckets with an S3 client or in the control panel. Path-style addressing
is the only kind that works. With the AWS CLI:

```sh
export AWS_ACCESS_KEY_ID=$(terraform output -raw access_key_id)
export AWS_SECRET_ACCESS_KEY=$(terraform output -raw secret_access_key)
export AWS_DEFAULT_REGION=$(terraform output -raw s3_region)
aws configure set default.s3.addressing_style path
aws s3api create-bucket --bucket my-bucket --endpoint-url "$(terraform output -raw s3_endpoint)"
```

The secret key is in the state file. Keep state in an encrypted backend.

## Cost and destroy

This orders something paid. `terraform plan` shows the price, and the apply
orders at exactly that price or not at all. `terraform destroy` fails until you
set `on_destroy = "cancel"` and apply it first.
