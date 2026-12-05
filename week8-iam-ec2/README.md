# Week 8: IAM and EC2 with the AWS CLI

Hands-on lab in AWS CloudShell (us-east-1) covering least-privilege IAM, role-based access for the CLI and EC2, and basic scaling. No long-term access keys were created at any point.

## What was built

- A least-privilege S3 policy: read objects under one prefix, list only that prefix (using a Condition on s3:prefix).
- Policy checks with IAM Access Analyzer (validate-policy) and the IAM policy simulator, covering allow, implicit deny and explicit deny.
- A CLI profile that assumes an IAM role using credential_source = EcsContainer, with expiry of the temporary credentials inspected.
- A boto3 script that reports which credential provider supplied credentials.
- A private S3 bucket with Block Public Access confirmed, used to test the role against real S3.
- An EC2 role, trust policy and instance profile.
- A t3.micro instance (Amazon Linux 2023) with IMDSv2 required, no key pair, and no inbound rules from the internet, managed through Systems Manager Run Command.
- An Auto Scaling group (launch template) scaled from 0 to 1 and back to 0.
- Full cleanup in dependency order, verified by a script that counts leftover resources.

## Key findings

| Observation | Meaning |
| --- | --- |
| 403 / AccessDenied | Credentials exist, but the policy does not allow the action |
| Unable to locate credentials | The credential chain found no credentials at all |
| Explicit deny + allow on the same object | Result is explicitDeny; a Deny always wins |
| No matching statement, or a false Condition | Result is implicitDeny |
| Instance profile disassociated | The instance lost access within seconds, with no change made on the instance |
| Instance profile re-associated | Access returned without a restart |

Role credentials are temporary and expire on their own. Removing the instance profile revokes access from outside the server, in one place, with no keys to hunt down.

## Repository layout
## Order of use

1. scripts/env.sh builds resource names from your account ID.
2. Replace the placeholders before use:
   - BUCKET_NAME becomes w8lab-<your account ID>
   - ACCOUNT_ID_HERE becomes your 12-digit account ID

   Example: sed -i "s/BUCKET_NAME/$BUCKET/g" policies/s3-read-allowed.json
3. Create the policy and roles, create the bucket, launch the instance, run scripts/check.sh through Run Command, then run scripts/gone.sh after disassociating the profile.
4. Run scripts/verify-clean.sh after cleanup. Every count should be 0.

## Cost and cleanup

The only billable resources were one t3.micro instance and a short-lived Auto Scaling instance (roughly $0.016 per hour). All resources were deleted and verify-clean.sh returned zero for every category.

## Notes

- The IAM policy simulator step needed an adjustment on the CLI version used. See troubleshooting.md.
- Account IDs are replaced with placeholders in all files.
