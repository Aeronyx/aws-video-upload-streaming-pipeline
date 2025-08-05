# IAM Module for Secure Service Access

This module defines IAM roles and policies for secure interactions between Lambda, MediaConvert, and CloudFront with S3 buckets.

## Roles Created

- **Lambda Execution Role**:  
  - Read from upload bucket  
  - Write to transcoded bucket  
  - Submit jobs to MediaConvert

- **MediaConvert Service Role**:  
  - Read from upload bucket  
  - Write to transcoded bucket

- **CloudFront S3 Access Role**:  
  - Read from transcoded bucket

## Usage

```hcl
module "iam" {
  source = "../iam"

  upload_bucket_arn      = module.s3.upload_bucket_arn
  transcoded_bucket_arn  = module.s3.transcoded_bucket_arn
  lambda_role_name       = "my-lambda-role"
  mediaconvert_role_name = "my-mc-role"
  cloudfront_role_name   = "my-cf-role"
}
```

## Inputs

See `variables.tf` for all configurable inputs.

## Outputs

- `lambda_role_arn`
- `mediaconvert_role_arn`
- `cloudfront_role_arn`

## Notes

- Policies are least-privilege and bucket-scoped.
- Integrate these roles with your Lambda, MediaConvert, and CloudFront resources as needed.
