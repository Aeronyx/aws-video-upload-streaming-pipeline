locals {
  # S3 object ARNs
  upload_bucket_objects_arn     = "${var.upload_bucket_arn}/*"
  transcoded_bucket_objects_arn = "${var.transcoded_bucket_arn}/*"
}
