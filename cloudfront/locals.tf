# Locals for cache policy and origin configuration
locals {
  # Use CloudFront managed cache policy for optimized caching if not overridden
  cache_policy_id = var.custom_cache_policy_id != null ? var.custom_cache_policy_id : "658327ea-f89d-4fab-a63d-7e88639e58f6" # Managed-CachingOptimized
}
