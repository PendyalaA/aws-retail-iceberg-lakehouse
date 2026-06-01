output "lakehouse_bucket_name" {
  value = module.s3.bucket_name
}

output "lakehouse_bucket_arn" {
  value = module.s3.bucket_arn
}

output "kms_key_arn" {
  value = module.kms.kms_key_arn
}