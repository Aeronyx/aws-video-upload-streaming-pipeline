# Root outputs for the video pipeline

output "cloudfront_domain_name" {
  description = "The domain name of the CloudFront distribution for streaming access."
  value       = module.cloudfront.cloudfront_domain_name
}

output "upload_bucket_id" {
  description = "ID of the upload S3 bucket."
  value       = module.s3.upload_bucket_id
}

output "transcoded_bucket_id" {
  description = "ID of the transcoded S3 bucket."
  value       = module.s3.transcoded_bucket_id
}

output "lambda_function_arn" {
  description = "ARN of the Lambda function."
  value       = module.lambda.lambda_function_arn
}

output "mediaconvert_queue_arn" {
  description = "ARN of the MediaConvert queue."
  value       = module.mediaconvert.mediaconvert_queue_arn
}
