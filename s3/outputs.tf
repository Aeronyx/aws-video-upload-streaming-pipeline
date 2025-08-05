# Outputs for S3 module

output "upload_bucket_id" {
  description = "ID of the upload S3 bucket."
  value       = aws_s3_bucket.upload_bucket.id
}

output "transcoded_bucket_id" {
  description = "ID of the transcoded S3 bucket."
  value       = aws_s3_bucket.transcoded_bucket.id
}

output "upload_bucket_arn" {
  description = "ARN of the upload S3 bucket."
  value       = aws_s3_bucket.upload_bucket.arn
}

output "transcoded_bucket_arn" {
  description = "ARN of the transcoded S3 bucket."
  value       = aws_s3_bucket.transcoded_bucket.arn
}
