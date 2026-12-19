import os
import boto3
from botocore.config import Config

s3 = boto3.client("s3", region_name="us-east-1", config=Config(signature_version="s3v4"))
url = s3.generate_presigned_url(
    "put_object",
    Params={"Bucket": os.environ["BUCKET"], "Key": "incoming/from-curl.txt"},
    ExpiresIn=300,
)
print(url)
