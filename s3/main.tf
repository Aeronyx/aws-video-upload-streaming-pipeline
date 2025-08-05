###############################################
# S3 Buckets for Video Upload and Transcoded Output
###############################################

# Upload bucket: stores raw video files (MOV, MP4, etc.)
resource "aws_s3_bucket" "upload_bucket" {
  bucket = var.upload_bucket_name

  versioning {
    enabled = true
  }

  # Enable server-side encryption by default
  server_side_encryption_configuration {
    rule {
      apply_server_side_encryption_by_default {
        sse_algorithm = "AES256"
      }
    }
  }

  # Lifecycle rule: transition to STANDARD_IA after 30 days, expire after 180 days
  lifecycle_rule {
    id      = "transition-and-expire-uploads"
    enabled = true
    transition {
      days          = 30
      storage_class = "STANDARD_IA"
    }
    expiration {
      days = 180
    }
    noncurrent_version_expiration {
      days = 90
    }
  }

  tags = {
    Name        = "Video Upload Bucket"
    Environment = "production"
    Purpose     = "Raw video uploads"
  }
}

# Transcoded bucket: stores streaming-ready video outputs
resource "aws_s3_bucket" "transcoded_bucket" {
  bucket = var.transcoded_bucket_name

  versioning {
    enabled = true
  }

  server_side_encryption_configuration {
    rule {
      apply_server_side_encryption_by_default {
        sse_algorithm = "AES256"
      }
    }
  }

  # Lifecycle rule: transition to STANDARD_IA after 30 days, expire after 365 days
  lifecycle_rule {
    id      = "transition-and-expire-transcoded"
    enabled = true
    transition {
      days          = 30
      storage_class = "STANDARD_IA"
    }
    expiration {
      days = 365
    }
    noncurrent_version_expiration {
      days = 180
    }
  }

  tags = {
    Name        = "Video Transcoded Bucket"
    Environment = "production"
    Purpose     = "Streaming-ready video outputs"
  }
}

###############################################
# S3 Bucket Policies
###############################################

# Allow Lambda to read uploaded videos (and list bucket)
data "aws_iam_policy_document" "upload_bucket_lambda" {
  statement {
    sid    = "AllowLambdaReadUploads"
    effect = "Allow"
    principals {
      type        = "AWS"
      identifiers = [var.lambda_function_arn]
    }
    actions = [
      "s3:GetObject",
      "s3:ListBucket"
    ]
    resources = [
      aws_s3_bucket.upload_bucket.arn,
      "${aws_s3_bucket.upload_bucket.arn}/*"
    ]
  }
}

resource "aws_s3_bucket_policy" "upload_bucket_policy" {
  bucket = aws_s3_bucket.upload_bucket.id
  policy = data.aws_iam_policy_document.upload_bucket_lambda.json
}

# Allow MediaConvert to write to transcoded bucket (if role provided)
data "aws_iam_policy_document" "transcoded_bucket_mediaconvert" {
  count = var.mediaconvert_role_arn == null ? 0 : 1
  statement {
    sid    = "AllowMediaConvertWrite"
    effect = "Allow"
    principals {
      type        = "AWS"
      identifiers = [var.mediaconvert_role_arn]
    }
    actions = [
      "s3:PutObject",
      "s3:PutObjectAcl"
    ]
    resources = [
      "${aws_s3_bucket.transcoded_bucket.arn}/*"
    ]
  }
}

resource "aws_s3_bucket_policy" "transcoded_bucket_policy" {
  count  = var.mediaconvert_role_arn == null ? 0 : 1
  bucket = aws_s3_bucket.transcoded_bucket.id
  policy = data.aws_iam_policy_document.transcoded_bucket_mediaconvert[0].json
}

###############################################
# S3 Event Notification for Upload Bucket
###############################################

# Ensure Lambda permission for S3 event trigger is set up in the root or Lambda module
resource "aws_s3_bucket_notification" "upload_notification" {
  bucket = aws_s3_bucket.upload_bucket.id

  lambda_function {
    lambda_function_arn = var.lambda_function_arn
    events              = ["s3:ObjectCreated:*"]
    # Optionally, filter by prefix or suffix if needed
    # filter_prefix       = "uploads/"
    # filter_suffix       = ".mov"
  }

  # Ensure Lambda permission is created elsewhere
  depends_on = [var.lambda_function_arn]
}
