# Lambda module variables
variable "lambda_function_name" {
  description = "Name for the Lambda function."
  type        = string
  default     = "video-transcode-lambda"
}

variable "lambda_runtime" {
  description = "Lambda runtime."
  type        = string
  default     = "python3.9"
}

variable "lambda_handler" {
  description = "Lambda handler entrypoint."
  type        = string
  default     = "lambda_function.handler"
}

variable "s3_upload_bucket_arn" {
  description = "ARN of the S3 upload bucket."
  type        = string
}

variable "mediaconvert_queue_arn" {
  description = "ARN of the MediaConvert queue."
  type        = string
}

variable "transcoded_bucket_name" {
  description = "Name of the S3 bucket for transcoded outputs."
  type        = string
}

variable "mediaconvert_role_arn" {
  description = "IAM Role ARN for MediaConvert jobs."
  type        = string
}
