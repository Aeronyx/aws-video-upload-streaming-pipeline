# Lambda Module: Video Transcode Orchestration

This module deploys an AWS Lambda function that orchestrates video transcoding jobs using AWS Elemental MediaConvert. The Lambda is triggered by new uploads to an S3 bucket and submits a MediaConvert job to transcode the uploaded video to a streaming format (e.g., HLS).

## Features
- Deploys Lambda using the community `terraform-aws-lambda` module for best practices.
- Handles S3 event notifications for new uploads.
- Submits MediaConvert jobs programmatically.
- Configures IAM permissions for S3 and MediaConvert access.

## Usage
```hcl
module "lambda_function" {
  source                = "./lambda"
  lambda_function_name  = "video-transcode-lambda"
  s3_upload_bucket_arn  = module.s3.upload_bucket_arn
  mediaconvert_queue_arn = module.mediaconvert.queue_arn
  transcoded_bucket_name = module.s3.transcoded_bucket_name
  mediaconvert_role_arn  = module.mediaconvert.role_arn
}
```

## Inputs
| Name                   | Description                                 | Type   | Default                  |
|------------------------|---------------------------------------------|--------|--------------------------|
| lambda_function_name   | Name for the Lambda function                | string | video-transcode-lambda   |
| lambda_runtime         | Lambda runtime                              | string | python3.9                |
| lambda_handler         | Lambda handler entrypoint                   | string | lambda_function.handler  |
| s3_upload_bucket_arn   | ARN of the S3 upload bucket                 | string | n/a                      |
| mediaconvert_queue_arn | ARN of the MediaConvert queue               | string | n/a                      |
| transcoded_bucket_name | Name of the S3 bucket for transcoded output | string | n/a                      |
| mediaconvert_role_arn  | IAM Role ARN for MediaConvert jobs          | string | n/a                      |

## Outputs
| Name                  | Description                      |
|-----------------------|----------------------------------|
| lambda_function_arn   | ARN of the Lambda function       |
| lambda_function_name  | Name of the Lambda function      |

## Lambda Function Code
- The Lambda function code is in `lambda_function.py`.
- You must zip this file as `lambda_function.zip` before applying Terraform:

```bash
cd lambda
zip lambda_function.zip lambda_function.py
```

## IAM Permissions
- Lambda is granted permission to read from the upload bucket and submit jobs to MediaConvert.
- Lambda permission resource allows S3 to invoke the function on new object creation.

## Notes
- Ensure the S3 event notification is configured to trigger this Lambda on new object creation (handled in the S3 module).
- The MediaConvert job settings in the Lambda code may need to be customized for your workflow.
