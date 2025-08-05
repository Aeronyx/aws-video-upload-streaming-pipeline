variable "upload_bucket_arn" {
  description = "ARN of the S3 bucket for raw video uploads."
  type        = string
}

variable "transcoded_bucket_arn" {
  description = "ARN of the S3 bucket for transcoded video outputs."
  type        = string
}

variable "mediaconvert_queue_arn" {
  description = "ARN of the MediaConvert queue (if needed for policy)."
  type        = string
  default     = null
}

variable "cloudfront_oai_arn" {
  description = "ARN of the CloudFront Origin Access Identity (if using OAI)."
  type        = string
  default     = null
}

variable "lambda_role_name" {
  description = "Name for the Lambda execution role."
  type        = string
  default     = "lambda-exec-role"
}

variable "mediaconvert_role_name" {
  description = "Name for the MediaConvert service role."
  type        = string
  default     = "mediaconvert-service-role"
}

variable "cloudfront_role_name" {
  description = "Name for the CloudFront S3 access role."
  type        = string
  default     = "cloudfront-s3-access-role"
}
