import os
import json
import boto3

def handler(event, context):
    """
    Lambda handler for S3 event to submit MediaConvert job.
    Triggered by S3 upload event.
    """
    print("Received event: " + json.dumps(event, indent=2))
    mediaconvert_client = boto3.client('mediaconvert')
    s3_bucket = event['Records'][0]['s3']['bucket']['name']
    s3_key = event['Records'][0]['s3']['object']['key']

    # Get environment variables
    mediaconvert_queue = os.environ.get('MEDIACONVERT_QUEUE')
    transcoded_bucket = os.environ.get('TRANSCODED_BUCKET')

    # Discover MediaConvert endpoint (best practice)
    endpoints = mediaconvert_client.describe_endpoints(MaxResults=1)
    mc_endpoint = endpoints['Endpoints'][0]['Url']
    mediaconvert = boto3.client('mediaconvert', endpoint_url=mc_endpoint)

    # Define MediaConvert job settings (simplified example for HLS)
    job_settings = {
        "Role": os.environ.get('MEDIACONVERT_ROLE_ARN'),
        "Settings": {
            "OutputGroups": [
                {
                    "Name": "Apple HLS",
                    "OutputGroupSettings": {
                        "Type": "HLS_GROUP_SETTINGS",
                        "HlsGroupSettings": {
                            "Destination": f"s3://{transcoded_bucket}/output/{s3_key}/"
                        }
                    },
                    "Outputs": [
                        {
                            "Preset": "System-Ott_Hls_Ts_Avc_Aac_16x9_1280x720p_30Hz_5.0Mbps",
                            "NameModifier": "_hls_720p"
                        }
                    ]
                }
            ],
            "Inputs": [
                {
                    "FileInput": f"s3://{s3_bucket}/{s3_key}"
                }
            ]
        },
        "Queue": mediaconvert_queue
    }

    # Submit job
    response = mediaconvert.create_job(**job_settings)
    print("MediaConvert job submitted: ", response['Job']['Id'])
    return {
        'statusCode': 200,
        'body': json.dumps({'job_id': response['Job']['Id']})
    }
