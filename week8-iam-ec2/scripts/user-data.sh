#!/bin/bash
echo "W8LAB-BOOT started"
TOKEN=$(curl -s -X PUT "http://169.254.169.254/latest/api/token" -H "X-aws-ec2-metadata-token-ttl-seconds: 300")
IID=$(curl -s -H "X-aws-ec2-metadata-token: $TOKEN" http://169.254.169.254/latest/meta-data/instance-id)
echo "W8LAB-BOOT instance-id=$IID"
echo "W8LAB-BOOT identity=$(aws sts get-caller-identity --region us-east-1 --query Arn --output text 2>&1)"
echo "W8LAB-BOOT s3-read=$(aws s3 cp s3://BUCKET_NAME/allowed/hello.txt - --region us-east-1 2>&1)"
echo "W8LAB-BOOT finished"
