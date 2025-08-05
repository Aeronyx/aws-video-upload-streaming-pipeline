# CloudFront Streaming Distribution Module

This module provisions an AWS CloudFront distribution for globally delivering streaming-ready video content from an S3 bucket. It is designed for use with transcoded outputs (e.g., HLS segments) and supports secure S3 access via Origin Access Identity (OAI).

## Features
- Uses the community `terraform-aws-cloudfront` module for best practices
- Configures S3 bucket as origin (transcoded video bucket)
- Optimized cache behavior for streaming (GET/HEAD, video content)
- HTTPS enforced with default CloudFront certificate
- Optional OAI for private S3 buckets
- Exposes distribution domain, ID, and OAI IAM ARN

## Usage
```hcl
module "cloudfront_distribution" {
  source                        = "terraform-aws-modules/cloudfront/aws"
  transcoded_bucket_domain_name = module.s3.transcoded_bucket_domain_name
  enable_oai                   = true
  cloudfront_price_class        = "PriceClass_100"
  default_ttl                  = 3600
}
```

## Inputs
| Name                         | Description                                              | Type    | Default           |
|------------------------------|----------------------------------------------------------|---------|-------------------|
| transcoded_bucket_domain_name| S3 bucket regional domain name for streaming content     | string  | n/a               |
| enable_oai                   | Enable Origin Access Identity for S3                     | bool    | true              |
| cloudfront_price_class       | CloudFront price class                                   | string  | PriceClass_100    |
| custom_cache_policy_id       | Custom cache policy ID (optional)                        | string  | null              |
| default_ttl                  | Default TTL for cache                                    | number  | 3600              |

## Outputs
| Name                         | Description                                              |
|------------------------------|----------------------------------------------------------|
| cloudfront_domain_name       | CloudFront distribution domain name                      |
| cloudfront_distribution_id   | CloudFront distribution ID                               |
| cloudfront_oai_iam_arn       | OAI IAM ARN (if enabled)                                 |

## Integration Notes
- Pass the output `transcoded_bucket_domain_name` from your S3 module.
- If your S3 bucket is private, keep `enable_oai = true` (recommended for security).
- For custom cache policies, supply the policy ID via `custom_cache_policy_id`.

## References
- [terraform-aws-cloudfront module](https://github.com/terraform-aws-modules/terraform-aws-cloudfront)
- [AWS CloudFront Distribution Resource](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/cloudfront_distribution)
