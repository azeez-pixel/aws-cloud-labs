# Serverless Notes API: API Gateway, Lambda and DynamoDB

A serverless notes service defined entirely in one AWS SAM template and deployed with the SAM CLI. A client sends a note over HTTPS and can read back all notes for a user. There are no servers to manage.

## Architecture

Client -> Amazon API Gateway (REST) -> AWS Lambda (Python 3.12) -> Amazon DynamoDB

| Route | Purpose |
|---|---|
| POST /notes | Saves one note |
| GET /notes/{userId} | Returns all notes for one user |

- Region: us-east-1
- Table: notes-table, on-demand billing, partition key userId, sort key noteId
- Function: notes-fn, with an execution role limited to dynamodb:PutItem and dynamodb:Query on this one table, and log writes to this one log group (least privilege)

## Repository contents

| File | Description |
|---|---|
| template.yaml | SAM template: table, log group, IAM role, function and API |
| src/app.py | Lambda handler |
| capacity.sh | Calculates read and write capacity units |
| screenshots/ | Evidence from the run |

## What this project demonstrates

Infrastructure as code. The whole stack is validated, built and deployed non-interactively with sam validate, sam build and sam deploy. Stack outputs are read with a CLI query instead of being copied by hand.

DynamoDB access patterns.
- A query on the partition key reads only that user's items. A scan reads the whole table and filters afterwards, which ScannedCount versus Count makes visible.
- Strongly consistent reads consumed twice the capacity of eventually consistent reads (1.0 versus 0.5 units).
- A sort-key condition reads a range inside a partition.
- A query without the partition key is rejected with a ValidationException.
- capacity.sh calculates RCU and WCU for standard, eventually consistent and transactional requests.

Lambda versions and aliases. Two versions were published and an alias named live was used for a weighted 90/10 canary split, then promoted fully to version 2. Rolling back is the same command with the earlier version.

Error diagnosis. A request to a route that does not exist returned HTTP 403 from API Gateway (Lambda was never called). A malformed request body returned HTTP 502 caused by a JSONDecodeError in the function, found in CloudWatch Logs.

## Finding: reserved concurrency was refused

Setting reserved concurrency on the function failed with InvalidParameterValueException. The account's total concurrency limit is 10, and Lambda requires the unreserved pool to stay at or above its minimum, so no capacity could be reserved. This is typical of new AWS accounts. The next step would be a Service Quotas increase request. Reserved concurrency was therefore reviewed conceptually and compared with provisioned concurrency, which is billed while configured and was deliberately not created.

## Screenshots

Reading one user's notes back through the API:



![Reading notes through the API](screenshots/step-4-2.jpg)



DynamoDB query, scan and capacity:



![DynamoDB design](screenshots/step-5.jpg)



## Deploy

Requires the AWS CLI and SAM CLI, and Python 3.12 on the build machine.

sam validate
sam build
sam deploy --stack-name notes-lab --region us-east-1 --s3-bucket <your-bucket> --capabilities CAPABILITY_IAM --no-confirm-changeset --no-fail-on-empty-changeset
## Clean up

sam delete --stack-name notes-lab --region us-east-1 --no-prompts
All resources from this run were deleted after testing, including the deployment bucket.
