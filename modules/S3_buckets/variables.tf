variable "bucket_name" {
  description = "The name of the S3 bucket"
  type        = string
}

variable "project_name" {
  description = "The name of the project"
  type        = string
}

variable "environment" {
  description = "The environment"
  type        = string
}

variable "kms_key_arn" {
  description = "The ARN of the KMS key to use for server-side encryption"
  type        = string
}