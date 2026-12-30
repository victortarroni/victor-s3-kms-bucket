provider "aws" {
  region = "eu-west-2"
}

module "s3_bucket" {
  source = "./modules/s3_buckets"

  bucket_name  = var.bucket_name
  project_name = var.project_name
  environment  = var.environment
  kms_key_arn  = aws_kms_key.this.arn
}