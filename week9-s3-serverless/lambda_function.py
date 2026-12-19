import json
import urllib.parse
import boto3

s3 = boto3.client("s3")

def lambda_handler(event, context):
    print("FULL EVENT: " + json.dumps(event))
    records = event.get("Records", [])
    for record in records:
        bucket = record["s3"]["bucket"]["name"]
        raw_key = record["s3"]["object"]["key"]
        key = urllib.parse.unquote_plus(raw_key)
        head = s3.head_object(Bucket=bucket, Key=key)
        summary = {
            "bucket": bucket,
            "raw_key": raw_key,
            "decoded_key": key,
            "size_bytes": record["s3"]["object"].get("size"),
            "event_time": record["eventTime"],
            "event_name": record["eventName"],
            "content_type": head.get("ContentType"),
            "encryption": head.get("ServerSideEncryption"),
            "request_id": context.aws_request_id,
        }
        print("SUMMARY: " + json.dumps(summary))
    return {"processed": len(records)}
