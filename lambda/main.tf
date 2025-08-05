terraform {
  required_version = ">= 1.5.0"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = ">= 4.0"
    }
  }
}

# Lambda function for orchestration using community module
module "lambda_function" {
  source        = "terraform-aws-modules/lambda/aws"
  function_name = var.lambda_function_name
  handler       = var.lambda_handler
  runtime       = var.lambda_runtime
  filename      = "${path.module}/lambda_function.zip" # You must zip lambda_function.py before apply

  environment_variables = {
    MEDIACONVERT_QUEUE    = var.mediaconvert_queue_arn
    TRANSCODED_BUCKET     = var.transcoded_bucket_name
    MEDIACONVERT_ROLE_ARN = var.mediaconvert_role_arn
  }

  # Attach policies for S3 and MediaConvert access
  attach_policy_json = true
  policy_json        = data.aws_iam_policy_document.lambda_policy.json
}

# IAM policy for Lambda to access S3 and MediaConvert
# (Expand as needed for least privilege)
data "aws_iam_policy_document" "lambda_policy" {
  statement {
    actions = [
      "s3:GetObject",
      "s3:ListBucket"
    ]
    resources = [
      var.s3_upload_bucket_arn,
      "${var.s3_upload_bucket_arn}/*"
    ]
  }

  statement {
    actions = [
      "mediaconvert:CreateJob",
      "mediaconvert:DescribeEndpoints"
    ]
    resources = ["*"]
  }
}

# Lambda permission for S3 event trigger
resource "aws_lambda_permission" "allow_s3" {
  statement_id  = "AllowExecutionFromS3"
  action        = "lambda:InvokeFunction"
  function_name = module.lambda_function.lambda_function_name
  principal     = "s3.amazonaws.com"
  source_arn    = var.s3_upload_bucket_arn
}
