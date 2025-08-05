# Local values for MediaConvert job settings (HLS example)
# This can be referenced in documentation or by Lambda

locals {
  hls_job_settings = jsonencode({
    "OutputGroups" : [
      {
        "Name" : "Apple HLS",
        "OutputGroupSettings" : {
          "Type" : "HLS_GROUP_SETTINGS",
          "HlsGroupSettings" : {
            "Destination" : "s3://${var.transcoded_bucket_arn}/hls/"
          }
        },
        "Outputs" : [
          {
            "Preset" : "System-Ott_Hls_Ts_Avc_Aac_16x9_1280x720p_29_97Hz_5.0Mbps",
            "NameModifier" : "-hls-720p"
          }
        ]
      }
    ],
    "Inputs" : [
      {
        "FileInput" : "s3://${var.upload_bucket_arn}/input.mov"
      }
    ]
  })
}
