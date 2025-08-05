# AWS Elemental MediaConvert Terraform Module

This module provisions an AWS Elemental MediaConvert queue and the necessary IAM role/policy for video transcoding workflows (e.g., HLS output). It is intended for use in automated video processing pipelines triggered by S3 and orchestrated by Lambda.

## Features
- Creates a dedicated MediaConvert queue for video jobs
- Configures an IAM role and policy for MediaConvert to access S3 buckets
- Provides a sample HLS job settings JSON for reference
- Outputs ARNs for queue and IAM role for integration with Lambda

## Usage
```hcl
module "mediaconvert" {
  source                = "./mediaconvert"
  upload_bucket_arn     = module.s3.upload_bucket_arn
  transcoded_bucket_arn = module.s3.transcoded_bucket_arn
}
```

## Variables
| Name                   | Description                                 | Type   | Default                     |
|------------------------|---------------------------------------------|--------|-----------------------------|
| queue_name             | Name for the MediaConvert queue             | string | "video-transcode-queue"     |
| queue_description      | Description for the queue                   | string | "Queue for video..."        |
| mediaconvert_role_name | Name for the IAM role                       | string | "mediaconvert-role"         |
| upload_bucket_arn      | ARN of the S3 upload bucket                 | string | n/a (required)              |
| transcoded_bucket_arn  | ARN of the S3 transcoded output bucket      | string | n/a (required)              |

## Outputs
| Name                    | Description                              |
|-------------------------|------------------------------------------|
| mediaconvert_queue_arn  | ARN of the MediaConvert queue            |
| mediaconvert_role_arn   | ARN of the IAM role for MediaConvert     |

## HLS Job Settings Example
See `locals.tf` for a sample HLS job settings JSON. Pass these settings to MediaConvert via Lambda when submitting jobs.

## Integration Notes
- The Lambda function that submits jobs to MediaConvert should use the queue ARN and IAM role ARN from this module.
- Ensure the S3 buckets grant MediaConvert write/read access (see IAM policy).
- Customize the job settings as needed for your workflow.
