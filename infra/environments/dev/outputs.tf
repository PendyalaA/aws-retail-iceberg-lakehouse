output "lakehouse_bucket_name" {
  value = module.s3.bucket_name
}

output "lakehouse_bucket_arn" {
  value = module.s3.bucket_arn
}

output "kms_key_arn" {
  value = module.kms.kms_key_arn
}

output "vpc_id" {
  value = module.vpc.vpc_id
}

output "private_subnet_ids" {
  value = module.vpc.private_subnet_ids
}

output "rds_security_group_id" {
  value = module.vpc.rds_security_group_id
}

output "glue_security_group_id" {
  value = module.vpc.glue_security_group_id
}

output "rds_endpoint" {
  value = module.rds.db_endpoint
}

output "rds_db_name" {
  value = module.rds.db_name
}

output "rds_jdbc_url" {
  value = module.rds.jdbc_url
}

output "db_secret_name" {
  value = module.secrets.db_secret_name
}

output "db_secret_arn" {
  value = module.secrets.db_secret_arn
}