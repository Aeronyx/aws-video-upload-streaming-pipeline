# Variables for S3 module

variable "upload_bucket_name" {
  description = "Name of the S3 bucket for raw video uploads."
  type        = string
}

variable "transcoded_bucket_name" {
  description = "Name of the S3 bucket for transcoded video outputs."
  type        = string
}

variable "lambda_function_arn" {
  description = "ARN of the Lambda function to trigger on new uploads."
  type        = string
}

variable "mediaconvert_role_arn" {
  description = "ARN of the IAM role used by MediaConvert to access the transcoded bucket."
  type        = string
  default     = null
}
