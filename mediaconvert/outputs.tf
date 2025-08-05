output "mediaconvert_queue_arn" {
  description = "ARN of the MediaConvert queue."
  value       = aws_media_convert_queue.transcode.arn
}

output "mediaconvert_role_arn" {
  description = "ARN of the IAM role for MediaConvert."
  value       = aws_iam_role.mediaconvert.arn
}
