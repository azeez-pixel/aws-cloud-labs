# Hello Bookshop: moving a small shop to AWS

A hands-on lab from my cloud operations course. The scenario: a small online bookshop runs on two old computers, and I help take the first steps to AWS.

**Region:** eu-north-1 (Stockholm). **Cost:** pennies; everything was cleaned up afterwards.

## What I built

1. **Manual deployment.** Created a Lambda function (`week5-manual-hello`, Python 3.13) by clicking in the Console, tested it, and read its CloudWatch logs.
2. **Automated deployment.** Deployed the same kind of function with a CloudFormation template ([`template.yaml`](template.yaml)). One stack created an IAM role and a Lambda function in the right order.
3. **CLI.** Listed, invoked and checked both functions from CloudShell ([`commands.md`](commands.md)).

## Manual vs automated

| | Console (manual) | CloudFormation (automated) |
|---|---|---|
| Easiest for | A single one-off learning task | Anything repeated |
| Settings | Chosen by hand each time, so copies can drift | Written once in the template |
| Extra resources | AWS created a role and policy I had to remember to delete | Deleting the stack removed everything |
| Other Regions | Repeat every click | Reuse the same file |

## What I learned

- Console, CLI, SDK and CloudFormation all call the **same AWS APIs**. They differ only in who or what makes the call: a person clicking, a person typing, a program, or a template.
- **Compute choice:** EC2 for full OS control, Lambda for short event-driven work, Elastic Beanstalk for standard web apps, ECS on Fargate for containers without servers, EKS for Kubernetes.
- **Migration:** the 7 Rs (rehost, replatform, refactor, repurchase, relocate, retain, retire). Rehost = move as is; replatform = small tweaks (database to RDS); refactor = rebuild for the cloud (function to Lambda).
- **Migration services:** Migration Evaluator (business case), Application Discovery Service (inventory), Application Migration Service (rehost servers), DMS (move databases while live), Schema Conversion (convert between database engines), Migration Hub (track progress).
- **AI services:** ask what goes in and what comes out. Audio to text: Transcribe. Text to audio: Polly. Text to another language: Translate. Text to meaning: Comprehend. Scanned documents: Textract. Images and video: Rekognition. Chatbots: Lex.

## Cleanup habits

Deleted the stack, the manual function, its extra IAM policy and role, both CloudWatch log groups, the CloudFormation template in S3, and the CloudShell folder. Left every resource that did not start with `week5` untouched.

## Note

No account IDs, ARNs or credentials are in this repo.
