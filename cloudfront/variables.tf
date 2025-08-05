variable "transcoded_bucket_domain_name" {
  description = "The regional domain name of the S3 bucket containing transcoded streaming videos. (e.g., from aws_s3_bucket.transcoded_bucket.bucket_regional_domain_name)"
  type        = string
}

variable "enable_oai" {
  description = "Whether to enable Origin Access Identity for secure S3 access."
  type        = bool
  default     = true
}

variable "cloudfront_price_class" {
  description = "The price class for CloudFront distribution. Use 'PriceClass_100' for North America/Europe, 'PriceClass_200' for more regions, or 'PriceClass_All' for global."
  type        = string
  default     = "PriceClass_100"
}

variable "custom_cache_policy_id" {
  description = "Optional custom cache policy ID for the default cache behavior. If not set, uses CloudFront Managed-CachingOptimized."
  type        = string
  default     = null
}

variable "default_ttl" {
  description = "Default TTL (in seconds) for objects in the CloudFront cache."
  type        = number
  default     = 3600
}
