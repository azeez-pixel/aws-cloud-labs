import boto3

for profile in [None, "w8lab"]:
    session = boto3.Session(profile_name=profile, region_name="us-east-1")
    creds = session.get_credentials()
    arn = session.client("sts").get_caller_identity()["Arn"]
    label = profile if profile else "default chain"
    print(f"{label}: provider={creds.method} identity={arn}")
