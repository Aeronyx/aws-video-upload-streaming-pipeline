# S3 Module for Video Upload and Transcoded Output

This module creates two S3 buckets:
- **Upload Bucket:** For raw video uploads (MOV, MP4, etc.)
- **Transcoded Bucket:** For streaming-ready video outputs

## Features
- Versioning and server-side encryption enabled
- Lifecycle rules for cost-effectiveness
- Bucket policies for Lambda and MediaConvert access
- S3 event notification to trigger Lambda on new uploads

## Usage Example

```hcl
module "video_s3" {
  source                = "./s3"
  upload_bucket_name    = "my-video-upload-bucket"
  transcoded_bucket_name = "my-video-transcoded-bucket"
  lambda_function_arn   = aws_lambda_function.transcode_lambda.arn
  mediaconvert_role_arn = aws_iam_role.mediaconvert_role.arn
}
```

## Outputs
- `upload_bucket_id`, `upload_bucket_arn`
- `transcoded_bucket_id`, `transcoded_bucket_arn`
