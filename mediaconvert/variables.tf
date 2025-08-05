variable "queue_name" {
  description = "Name for the MediaConvert queue."
  type        = string
  default     = "video-transcode-queue"
}

variable "queue_description" {
  description = "Description for the MediaConvert queue."
  type        = string
  default     = "Queue for video transcoding jobs"
}

variable "mediaconvert_role_name" {
  description = "Name for the IAM role used by MediaConvert."
  type        = string
  default     = "mediaconvert-role"
}

variable "upload_bucket_arn" {
  description = "ARN of the S3 bucket for raw video uploads."
  type        = string
}

variable "transcoded_bucket_arn" {
  description = "ARN of the S3 bucket for transcoded video outputs."
  type        = string
}
