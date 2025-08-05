# IAM Role for Lambda Execution
resource "aws_iam_role" "lambda_exec" {
  name        = var.lambda_role_name
  description = "IAM role for Lambda to access S3 buckets and submit MediaConvert jobs."
  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Effect    = "Allow"
      Principal = { Service = "lambda.amazonaws.com" }
      Action    = "sts:AssumeRole"
    }]
  })
}

# Policy for Lambda: S3 read (upload), S3 write (transcoded), MediaConvert submit
resource "aws_iam_policy" "lambda_policy" {
  name        = "${var.lambda_role_name}-policy"
  description = "Least-privilege policy for Lambda to interact with S3 and MediaConvert."
  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect = "Allow"
        Action = [
          "s3:GetObject",
          "s3:ListBucket"
        ]
        Resource = [
          var.upload_bucket_arn,
          local.upload_bucket_objects_arn
        ]
      },
      {
        Effect = "Allow"
        Action = [
          "s3:PutObject",
          "s3:GetObject",
          "s3:ListBucket"
        ]
        Resource = [
          var.transcoded_bucket_arn,
          local.transcoded_bucket_objects_arn
        ]
      },
      {
        Effect = "Allow"
        Action = [
          "mediaconvert:CreateJob",
          "mediaconvert:GetJob",
          "mediaconvert:ListJobs"
        ]
        Resource = "*"
      }
    ]
  })
}

resource "aws_iam_role_policy_attachment" "lambda_attach" {
  role       = aws_iam_role.lambda_exec.name
  policy_arn = aws_iam_policy.lambda_policy.arn
}

# IAM Role for MediaConvert Service
resource "aws_iam_role" "mediaconvert_service" {
  name        = var.mediaconvert_role_name
  description = "IAM role for MediaConvert to access S3 buckets."
  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Effect    = "Allow"
      Principal = { Service = "mediaconvert.amazonaws.com" }
      Action    = "sts:AssumeRole"
    }]
  })
}

# Policy for MediaConvert: S3 read (upload), S3 write (transcoded)
resource "aws_iam_policy" "mediaconvert_policy" {
  name        = "${var.mediaconvert_role_name}-policy"
  description = "Least-privilege policy for MediaConvert to read from upload bucket and write to transcoded bucket."
  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect = "Allow"
        Action = [
          "s3:GetObject",
          "s3:ListBucket"
        ]
        Resource = [
          var.upload_bucket_arn,
          local.upload_bucket_objects_arn
        ]
      },
      {
        Effect = "Allow"
        Action = [
          "s3:PutObject",
          "s3:GetObject",
          "s3:ListBucket"
        ]
        Resource = [
          var.transcoded_bucket_arn,
          local.transcoded_bucket_objects_arn
        ]
      }
    ]
  })
}

resource "aws_iam_role_policy_attachment" "mediaconvert_attach" {
  role       = aws_iam_role.mediaconvert_service.name
  policy_arn = aws_iam_policy.mediaconvert_policy.arn
}

# IAM Role for CloudFront (if using OAI/OAC)
resource "aws_iam_role" "cloudfront_s3_access" {
  name        = var.cloudfront_role_name
  description = "IAM role for CloudFront to read from the transcoded S3 bucket."
  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Effect    = "Allow"
      Principal = { Service = "cloudfront.amazonaws.com" }
      Action    = "sts:AssumeRole"
    }]
  })
}

resource "aws_iam_policy" "cloudfront_policy" {
  name        = "${var.cloudfront_role_name}-policy"
  description = "Least-privilege policy for CloudFront to read from the transcoded S3 bucket."
  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect = "Allow"
        Action = [
          "s3:GetObject"
        ]
        Resource = [
          local.transcoded_bucket_objects_arn
        ]
      }
    ]
  })
}

resource "aws_iam_role_policy_attachment" "cloudfront_attach" {
  role       = aws_iam_role.cloudfront_s3_access.name
  policy_arn = aws_iam_policy.cloudfront_policy.arn
}
