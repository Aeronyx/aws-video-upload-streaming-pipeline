# Root Terraform variable values for AWS Video Upload & Streaming Pipeline
# Replace these dummy values with your actual AWS resource names/IDs as needed.

# S3 bucket names
upload_bucket_name = "my-upload-bucket-demo"   # S3 bucket for raw video uploads
transcoded_bucket_name = "my-transcoded-bucket-demo" # S3 bucket for transcoded streaming outputs

# Lambda function config
lambda_function_name = "video-transcode-trigger" # Name for the Lambda function
lambda_runtime = "python3.11" # Lambda runtime
lambda_handler = "lambda_function.lambda_handler" # Lambda handler

# MediaConvert
mediaconvert_queue_name = "video-transcode-queue" # Name for MediaConvert queue

# CloudFront
cloudfront_comment = "Video Streaming CDN"

# IAM role names (optional, can use defaults)
lambda_role_name = "lambda-exec-role-demo"
mediaconvert_role_name = "mediaconvert-service-role-demo"
cloudfront_role_name = "cloudfront-s3-access-role-demo"

# AWS region
aws_region = "us-east-1" # Set your preferred AWS region

# (Add any other required variables from variables.tf files here)
