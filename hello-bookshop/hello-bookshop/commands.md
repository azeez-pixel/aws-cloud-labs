# AWS CLI commands used in the Hello Bookshop lab

All commands were run in AWS CloudShell (Region: eu-north-1, Stockholm).

| Command | What it does |
|---|---|
| `mkdir -p ~/week5-lab` | Creates a working folder (`-p` = no error if it exists) |
| `cd ~/week5-lab` | Moves into that folder |
| `aws --version` | Shows the AWS CLI version (should start with `aws-cli/2`) |
| `aws sts get-caller-identity` | Shows which account and identity is making requests (read only) |
| `echo $AWS_REGION` | Prints the Region the CLI is using |
| `aws lambda list-functions --query "Functions[].FunctionName" --output table` | Lists Lambda function names as a table |
| `aws lambda invoke --function-name week5-auto-hello auto-response.json` | Calls the function once and saves its answer to a file |
| `cat auto-response.json` | Prints the saved answer |
| `aws lambda invoke --function-name week5-missing-hello missing-response.json` | Deliberate failure: returns `ResourceNotFoundException` |
| `aws cloudformation describe-stacks --stack-name week5-auto-hello-stack --query "Stacks[0].StackStatus" --output text` | Prints the stack status (`CREATE_COMPLETE`) |
| `aws lambda get-function --function-name week5-auto-hello --query "Configuration.Runtime" --output text` | Prints the function's runtime |
| `rm -rf ~/week5-lab` | Deletes the lab folder (cleanup) |

## Same action, four ways

| Action | API action | CLI | Python SDK (boto3) |
|---|---|---|---|
| List functions | `ListFunctions` | `aws lambda list-functions` | `list_functions()` |
| Run a function | `Invoke` | `aws lambda invoke` | `invoke()` |
| Create a function | `CreateFunction` | `aws lambda create-function` | `create_function()` |
| Check a stack | `DescribeStacks` | `aws cloudformation describe-stacks` | `describe_stacks()` |
