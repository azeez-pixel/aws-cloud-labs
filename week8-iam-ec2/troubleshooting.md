# Troubleshooting notes

## IAM policy simulator: "Policy input list item 1 has invalid content"

Command that failed
Checks performed

- $BUCKET was set correctly.
- The Resource lines in the policy contained the correct bucket name.
- Access Analyzer validation of the same file returned [], so the JSON was valid.

Likely cause

--policy-input-list expects a list of strings, each holding one policy document. On the CLI version used, file:// passed the file as a JSON object rather than as a string inside a list. This is the most likely cause; it was not confirmed against the CLI version's release notes.

Fix

Use jq to convert each policy to a string and wrap it in a list.

One policy:
Two policies (allow and deny):
## Other observations

- New IAM roles and instance profiles can take several seconds to become usable, so short sleep commands are used before assuming a role or launching an instance.
- On the instance, /root/.aws/cli exists after the AWS CLI runs as root. No credentials or config file exists, so no keys are stored on disk.
- Disassociating the instance profile removes access within seconds. Removing the role from inside the profile is documented to take up to an hour.
