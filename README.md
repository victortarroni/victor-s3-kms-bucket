# AWS S3 Bucket – KMS Encryption | Terraform

## Project Overview

This project demonstrates the provisioning of a secure, private Amazon S3 bucket using Terraform and reusable infrastructure modules.

The infrastructure is designed following Infrastructure as Code (IaC) principles, allowing AWS resources to be provisioned, configured and managed through declarative configuration files rather than manual console operations.

The project uses a modular Terraform structure to separate infrastructure configuration from resource implementation, improving reusability, maintainability and scalability.

## Technologies Used

- **AWS:** Amazon S3, AWS Key Management Service (KMS)
- **Infrastructure as Code:** Terraform
- **Provider:** AWS Terraform Provider
- **Region:** eu-west-2 (London)
- **Encryption:** Server-Side Encryption with AWS KMS (SSE-KMS)
- **Version Control:** Git / GitHub

## Infrastructure Overview

The project provisions a private Amazon S3 bucket with the following configurations:

| Feature | Configuration |
|---|---|
| S3 Bucket | Created using Terraform |
| Versioning | Enabled |
| Server-Side Encryption | AWS KMS (SSE-KMS) |
| Public Access | Fully blocked |
| Resource Tagging | Project and environment |
| AWS Region | eu-west-2 |

## Project Structure

```text
s3-kms-bucket-project/
│
├── main.tf
├── variables.tf
├── outputs.tf
├── terraform.tfvars
├── backend.tf
├── .gitignore
├── README.md
└── modules/
    └── s3_bucket/
        ├── main.tf
        ├── variables.tf
        └── outputs.tf
```

### Root Module

The root module is responsible for configuring the AWS provider, declaring input variables and calling the reusable S3 module.

It also exposes the outputs returned by the child module and configures the Terraform backend.

### S3 Bucket Module

The `s3_bucket` module contains the AWS resource definitions.

It provisions the S3 bucket and configures versioning, AWS KMS server-side encryption and public access restrictions.

## Security Features

### 1. Object Versioning

Versioning is enabled to maintain multiple versions of objects stored within the bucket.

This helps recover previous object versions in situations involving accidental deletion or unwanted modifications.

### 2. Server-Side Encryption with AWS KMS

The bucket uses AWS Key Management Service (SSE-KMS) for server-side encryption.

Objects uploaded to the bucket are encrypted at rest using encryption keys managed through AWS KMS.

This provides an additional layer of encryption key management and access control compared to standard S3-managed encryption (SSE-S3).

### 3. Public Access Restrictions

All four S3 Block Public Access settings are enabled:

- Block public ACLs.
- Block public bucket policies.
- Ignore public ACLs.
- Restrict public bucket policies.

These settings provide an additional layer of protection against accidental public exposure.

Access to the bucket is controlled through appropriate AWS IAM permissions.

## Deployment

### Prerequisites

- An AWS account.
- AWS CLI installed and configured.
- Terraform installed.
- Valid AWS credentials with the necessary IAM permissions.
- Appropriate AWS KMS permissions.

### Deployment Steps

**1. Initialise Terraform**

```bash
terraform init
```

**2. Review the execution plan**

```bash
terraform plan
```

**3. Provision the infrastructure**

```bash
terraform apply
```

Review the proposed changes and confirm the deployment when prompted.

**4. Retrieve the infrastructure outputs**

```bash
terraform output
```

## Infrastructure Outputs

The root module exposes outputs describing the provisioned S3 infrastructure.

These may include:

- `bucket_arn`: Amazon Resource Name of the S3 bucket.
- `bucket_name`: Name of the S3 bucket.
- `bucket_region`: AWS region where the bucket is provisioned.

## Cleanup

To remove the infrastructure provisioned by Terraform:

```bash
terraform destroy
```

**Important:** Ensure that any required objects and data have been backed up before destroying the infrastructure. Versioning does not automatically protect data against intentional infrastructure destruction.

## Key Learning Outcomes

Through this project, I have practised:

- Provisioning AWS infrastructure using Terraform.
- Structuring Terraform projects using reusable modules.
- Configuring Amazon S3 security features.
- Implementing server-side encryption using AWS KMS.
- Understanding the differences between SSE-S3 and SSE-KMS.
- Enabling S3 object versioning.
- Restricting public access to S3 buckets.
- Applying AWS resource tagging.
- Managing infrastructure through Terraform variables and outputs.
- Following Infrastructure as Code principles.

## Project Configuration

The deployment variables are defined in `terraform.tfvars`.

Example:

```hcl
bucket_name = "victor-s3-kms-bucket"
project     = "my_test_project"
environment = "production"
```

# Troubleshooting and Lessons Learned


## 1. Terraform Module Input Variables

**Problem:** The root module initially used argument names that did not match the child module's declared variables.

**Solution:** Aligned the module arguments with the child module's `variables.tf` declarations.

**What I learned:** Terraform child modules receive input values through explicitly declared variables.

## 2. KMS Key ARN Integration

**Problem:** The S3 module needed the ARN of the KMS key to configure SSE-KMS encryption.

**Solution:** Passed `aws_kms_key.this.arn` from the root module into the child module through `kms_key_arn`.

**What I learned:** How to reference resources across Terraform modules and establish dependencies.

## 3. Root Module vs Child Module Outputs

**Problem:** Understanding how outputs are exposed between modules.

**Solution:** Used resource references inside the child module and module output references inside the root environment.

**What I learned:** How Terraform exposes infrastructure information through module outputs.