module "vpc" {
  source       = "../../modules/vpc"
  aws_region   = var.aws_region
  project_name = var.project_name
  environment  = var.environment
}

module "kms" {
  source       = "../../modules/kms"
  project_name = var.project_name
  environment  = var.environment
}

module "s3" {
  source       = "../../modules/s3"
  project_name = var.project_name
  environment  = var.environment
  kms_key_arn  = module.kms.kms_key_arn
}