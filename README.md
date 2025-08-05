# AWS Video Upload & Streaming Pipeline

## Overview
This project provisions a complete AWS-based video upload and streaming pipeline using Terraform. Customers upload raw video files (MOV, MP4, etc.) to S3. An event-driven Lambda function triggers AWS Elemental MediaConvert to transcode the videos into streaming formats (e.g., HLS). The transcoded outputs are stored in a separate S3 bucket and delivered globally via CloudFront.

## Architecture Diagram
```mermaid
graph TD
  subgraph AWS
    U["Customer"]
    S3U["S3 Upload Bucket"]
    Lambda((Lambda))
    MC["MediaConvert"]
    S3T["S3 Transcoded Bucket"]
    CF["CloudFront"]
    U -- Upload --> S3U
    S3U -- Event --> Lambda
    Lambda -- Submit Job --> MC
    MC -- Output --> S3T
    CF -- Serve --> S3T
    U -- Stream --> CF
  end
```

## Components
- **S3 Buckets:** For raw uploads and transcoded outputs
- **Lambda:** Orchestrates workflow, triggers MediaConvert
- **MediaConvert:** Transcodes videos to streaming formats
- **CloudFront:** Delivers streaming-ready content globally
- **IAM:** Secure roles and policies for all interactions

## Usage Instructions
1. **Edit `terraform.tfvars`:**
   - Set your S3 bucket names, Lambda config, MediaConvert queue name, IAM role names, and AWS region. Use the provided comments as a guide.
2. **Initialize Terraform:**
   ```sh
   terraform init
   ```
3. **Validate the configuration:**
   ```sh
   terraform validate
   ```
   - Fix any errors reported (see Next Steps below).
4. **Apply the configuration:**
   ```sh
   terraform apply
   ```
5. **Upload a video:**
   - Upload a video file to the upload S3 bucket. The pipeline will automatically process and deliver it via CloudFront.

## Inputs (see `variables.tf` and `terraform.tfvars`)
- `upload_bucket_name`: Name for the raw upload S3 bucket
- `transcoded_bucket_name`: Name for the transcoded output S3 bucket
- `lambda_function_name`, `lambda_runtime`, `lambda_handler`: Lambda configuration
- `mediaconvert_queue_name`: Name for the MediaConvert queue
- `cloudfront_comment`: Description for the CloudFront distribution
- `aws_region`: AWS region to deploy resources

## Outputs
- `cloudfront_domain_name`: URL to access streaming content
- `upload_bucket_id`, `transcoded_bucket_id`: S3 bucket IDs
- `lambda_function_arn`: Lambda function ARN
- `mediaconvert_queue_arn`: MediaConvert queue ARN

## Next Steps
- Edit `terraform.tfvars` with your actual values.
- Run `terraform validate` and fix any errors (see below).
- Deploy with `terraform apply`.
- Extend for authentication, monitoring, or multi-environment as needed.

## Notes
- **Validation:** There may be syntax or variable errors remaining; use `terraform validate` to identify and fix them.
- **Lambda Deployment:** Ensure the Lambda deployment package is built and available if using custom code.
- **Security:** IAM roles and policies are scoped for least privilege, but review for your compliance needs.

---

© CloudGo Video Pipeline Example
