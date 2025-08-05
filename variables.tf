# Root variables for orchestration

variable "upload_bucket_name" {
  description = "Name of the S3 bucket for raw video uploads."
  type        = string
}

variable "transcoded_bucket_name" {
  description = "Name of the S3 bucket for transcoded video outputs."
  type        = string
}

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

variable "enable_oai" {
  description = "Whether to enable Origin Access Identity for secure S3 access."
  type        = bool
  default     = true
}

variable "cloudfront_price_class" {
  description = "The price class for CloudFront distribution."
  type        = string
  default     = "PriceClass_100"
}

variable "custom_cache_policy_id" {
  description = "Optional custom cache policy ID for the default cache behavior."
  type        = string
  default     = null
}

variable "default_ttl" {
  description = "Default TTL (in seconds) for objects in the CloudFront cache."
  type        = number
  default     = 3600
}
