# Root module to orchestrate all components for the video upload and streaming pipeline

# S3 module: manages upload and transcoded buckets
module "s3" {
  source = "./s3"

  upload_bucket_name     = var.upload_bucket_name
  transcoded_bucket_name = var.transcoded_bucket_name
  lambda_function_arn    = module.lambda.lambda_function_arn
  mediaconvert_role_arn  = module.iam.mediaconvert_role_arn
}

# IAM module: creates all roles and policies
module "iam" {
  source = "./iam"
  upload_bucket_arn      = module.s3.upload_bucket_arn
  transcoded_bucket_arn  = module.s3.transcoded_bucket_arn
  mediaconvert_queue_arn = module.mediaconvert.mediaconvert_queue_arn
  cloudfront_oai_arn     = module.cloudfront.cloudfront_oai_iam_arn
}

# MediaConvert module: creates queue and IAM role
module "mediaconvert" {
  source = "./mediaconvert"

  upload_bucket_arn     = module.s3.upload_bucket_arn
  transcoded_bucket_arn = module.s3.transcoded_bucket_arn
  # Use defaults for queue and role names
}

# Lambda module: triggers on S3 upload, submits MediaConvert jobs
module "lambda" {
  source = "./lambda"

  lambda_function_name   = var.lambda_function_name
  lambda_runtime         = var.lambda_runtime
  lambda_handler         = var.lambda_handler
  s3_upload_bucket_arn   = module.s3.upload_bucket_arn
  mediaconvert_queue_arn = module.mediaconvert.mediaconvert_queue_arn
  transcoded_bucket_name = var.transcoded_bucket_name
  mediaconvert_role_arn  = module.iam.mediaconvert_role_arn
  depends_on             = [module.iam, module.s3, module.mediaconvert]
}

# CloudFront module: serves transcoded content globally
module "cloudfront" {
  source = "./cloudfront"

  transcoded_bucket_domain_name = module.s3.transcoded_bucket_id
  enable_oai                    = var.enable_oai
  cloudfront_price_class        = var.cloudfront_price_class
  custom_cache_policy_id        = var.custom_cache_policy_id
  default_ttl                   = var.default_ttl
  depends_on                    = [module.s3]
}
