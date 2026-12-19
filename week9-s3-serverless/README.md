# Week 9: Amazon S3 and Serverless Computing

Hands-on lab covering Amazon S3 storage features and an event-driven AWS Lambda function, run entirely from AWS CloudShell in us-east-1.

## What this lab covers

S3 (Parts 1-5)
- Buckets, objects, keys, prefixes and the flat namespace
- Storage classes and their minimum duration and size charges
- Versioning, delete markers and recovering a deleted object
- Default encryption (SSE-S3) and a lifecycle rule for noncurrent versions and incomplete multipart uploads
- Block Public Access, Object Ownership, and a bucket policy that denies requests without TLS
- Presigned GET and PUT URLs, multipart upload (automatic and manual) and byte-range reads

Serverless (Parts 6-8)
- Lambda execution role with a trust policy and least-privilege permissions
- Python Lambda function (128 MB memory, 10 second timeout) with one-day log retention
- S3 event notification filtered on the uploads/ prefix and .txt suffix
- Tracing an upload from S3 to a CloudWatch Logs entry, including URL-encoded keys
- Diagnosing a silent failure caused by a missing invoke permission

## Files

    lambda_function.py     Lambda handler: logs the event and reads object metadata
    presign_put.py         Generates a presigned PUT URL with boto3
    encryption.json        Default bucket encryption (SSE-S3, SSE-C blocked)
    lifecycle.json         Lifecycle rule: transition, noncurrent expiry, abort multipart
    tls-policy.json        Bucket policy denying non-TLS requests
    trust-policy.json      Lambda execution role trust policy
    s3-read-policy.json    Inline policy: s3:GetObject on uploads/* only
    notification.json      S3 to Lambda event notification with prefix/suffix filters

## Key takeaways

- A plain delete in a versioned bucket only adds a delete marker; the data stays stored and billed until the version itself is removed.
- An explicit deny in a bucket policy overrides an identity's own allow.
- A presigned URL acts as its signer and stops working when the signing credentials expire, even before its own expiry.
- S3 invokes Lambda asynchronously, so a missing invoke permission fails silently: the upload succeeds and the function never runs.
- A function must never write into the prefix that triggers it, or it creates an infinite loop.

## Notes

- The AWS account ID has been replaced with the placeholder <ACCOUNT_ID> in all files.
- Bucket names in the lab are built as week9-lab-<ACCOUNT_ID>.
- All resources were deleted at the end of the lab.
