# Main resources for AWS Elemental MediaConvert configuration

resource "aws_media_convert_queue" "transcode" {
  name         = var.queue_name
  description  = var.queue_description
  pricing_plan = "ON_DEMAND"
  # Optionally, tags can be added here
}

# IAM role for MediaConvert to access S3 buckets
resource "aws_iam_role" "mediaconvert" {
  name               = var.mediaconvert_role_name
  assume_role_policy = data.aws_iam_policy_document.mediaconvert_assume_role_policy.json
}

# IAM policy for S3 access
resource "aws_iam_policy" "mediaconvert_s3" {
  name        = "mediaconvert-s3-access-policy"
  description = "Allow MediaConvert to access S3 buckets for input and output."
  policy      = data.aws_iam_policy_document.mediaconvert_s3.json
}

resource "aws_iam_role_policy_attachment" "mediaconvert_s3" {
  role       = aws_iam_role.mediaconvert.name
  policy_arn = aws_iam_policy.mediaconvert_s3.arn
}

# Data source for trust policy
# Allows MediaConvert to assume this role
# https://docs.aws.amazon.com/mediaconvert/latest/ug/iam-role.html
data "aws_iam_policy_document" "mediaconvert_assume_role_policy" {
  statement {
    effect = "Allow"
    principals {
      type        = "Service"
      identifiers = ["mediaconvert.amazonaws.com"]
    }
    actions = ["sts:AssumeRole"]
  }
}

# Data source for S3 access policy
# Grants MediaConvert permission to read from the upload bucket and write to the transcoded bucket
# Bucket ARNs are passed as variables

data "aws_iam_policy_document" "mediaconvert_s3" {
  statement {
    effect = "Allow"
    actions = [
      "s3:GetObject",
      "s3:ListBucket"
    ]
    resources = [
      var.upload_bucket_arn,
      "${var.upload_bucket_arn}/*"
    ]
  }
  statement {
    effect = "Allow"
    actions = [
      "s3:PutObject",
      "s3:ListBucket"
    ]
    resources = [
      var.transcoded_bucket_arn,
      "${var.transcoded_bucket_arn}/*"
    ]
  }
}
