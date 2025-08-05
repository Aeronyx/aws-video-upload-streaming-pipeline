output "lambda_role_arn" {
  description = "ARN of the Lambda execution role."
  value       = aws_iam_role.lambda_exec.arn
}

output "mediaconvert_role_arn" {
  description = "ARN of the MediaConvert service role."
  value       = aws_iam_role.mediaconvert_service.arn
}

output "cloudfront_role_arn" {
  description = "ARN of the CloudFront S3 access role."
  value       = aws_iam_role.cloudfront_s3_access.arn
}
