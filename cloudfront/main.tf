# CloudFront distribution for streaming transcoded video content

module "cloudfront_distribution" {
  source = "terraform-aws-modules/cloudfront/aws"

  # S3 origin for transcoded video
  origin = {
    transcoded = {
      domain_name = var.transcoded_bucket_domain_name
      origin_id   = "S3TranscodedOrigin"
      origin_type = "s3"
      origin_access_control = var.enable_oai ? {
        cloudfront_access_identity_path = null # Let module create OAI
      } : null
    }
  }

  default_cache_behavior = {
    target_origin_id       = "S3TranscodedOrigin"
    viewer_protocol_policy = "redirect-to-https"
    allowed_methods        = ["GET", "HEAD"]
    cached_methods         = ["GET", "HEAD"]
    cache_policy_id        = local.cache_policy_id
    compress               = true
    default_ttl            = var.default_ttl
  }

  enabled         = true
  price_class     = var.cloudfront_price_class
  http_version    = "http2"
  is_ipv6_enabled = true
  comment         = "CloudFront for streaming transcoded video content."

  # SSL: Use default CloudFront certificate (for .cloudfront.net domain)
  viewer_certificate = {
    cloudfront_default_certificate = true
  }

  # Logging, error pages, and other advanced options can be added as needed
}
