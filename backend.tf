terraform {
  backend "s3" {
    
    bucket       = "victortarroni-terraform-state"
    key          = "terraform.kms_bucket.tfstate"
    region       = "eu-west-2"
    use_lockfile = true
  }
}