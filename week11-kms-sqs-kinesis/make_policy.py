import json, os, sys
queue = sys.argv[1]
account = os.environ["ACCOUNT_ID"]
policy = {
    "Version": "2012-10-17",
    "Statement": [{
        "Sid": "AllowOnlyTheWk11Topic",
        "Effect": "Allow",
        "Principal": {"Service": "sns.amazonaws.com"},
        "Action": "sqs:SendMessage",
        "Resource": f"arn:aws:sqs:us-east-1:{account}:{queue}",
        "Condition": {"ArnEquals": {"aws:SourceArn": os.environ["TOPIC_ARN"]}}
    }]
}
print(json.dumps({"Policy": json.dumps(policy)}))
