output "cloudfront_domain_name" {
  description = "The domain name of the CloudFront distribution."
  value       = module.cloudfront_distribution.cloudfront_distribution_domain_name
}

output "cloudfront_distribution_id" {
  description = "The ID of the CloudFront distribution."
  value       = module.cloudfront_distribution.cloudfront_distribution_id
}

output "cloudfront_oai_iam_arn" {
  description = "The IAM ARN of the CloudFront Origin Access Identity (if enabled)."
  value       = var.enable_oai ? module.cloudfront_distribution.cloudfront_origin_access_identity_iam_arn : null
}
