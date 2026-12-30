output "s3_endpoint" {
  description = "Point your S3 client here."
  value       = data.vpsgb_object_storage.media.s3_endpoint
}

output "s3_region" {
  description = "The region to sign requests for."
  value       = data.vpsgb_object_storage.media.s3_region
}

output "access_key_id" {
  value = vpsgb_object_storage_access_key.app.access_key_id
}

output "secret_access_key" {
  value     = vpsgb_object_storage_access_key.app.secret_access_key
  sensitive = true
}
