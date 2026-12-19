# Week 11: KMS, SQS/SNS and Kinesis

Hands-on AWS lab run entirely from the AWS CLI in CloudShell (us-east-1). It covers encryption with KMS, messaging with SQS and SNS, and streaming with Kinesis.

## What was built

| Area | What was done |
|---|---|
| KMS | Customer managed key with alias, key policy review, direct encrypt/decrypt, the 4,096-byte limit, envelope encryption with a data key and encryption context, key rotation, disable/enable |
| SQS | Standard queue with a dead-letter queue, visibility timeout and receive counts, redrive, receipt-handle delete, FIFO queue with message groups and deduplication |
| SNS | Topic fan-out to two queues using scoped queue policies (SourceArn condition) |
| Kinesis | One-shard stream, ordered writes with partition keys, reads from TRIM_HORIZON, shard hash range, stream deleted after the demo |

## Repository contents

- env.sh: lab variables rebuilt from fixed resource names
- watch_visibility.sh: shows a message hiding and reappearing after the visibility timeout
- make_policy.py: generates a least-privilege SQS queue policy for SNS delivery

## Key points

- KMS Encrypt accepts at most 4,096 bytes. Larger data uses envelope encryption: GenerateDataKey, encrypt locally, store the encrypted data key, discard the plaintext key.
- A message reappears when its visibility timeout expires. Consumers must delete it with the receipt handle, and messages exceeding maxReceiveCount move to the DLQ.
- Kinesis keeps records until retention ends, so consumers can replay them. Ordering holds within a shard.

## Cost and cleanup

The Kinesis shard bills hourly, so the stream was deleted at the end of its section. The KMS key was scheduled for deletion with the minimum 7-day window and does not bill while pending deletion.

## Scope

The Elastic Beanstalk section of this lab was not run, so no Beanstalk code is included.

## Notes

Resource names use the wk11- prefix. Account IDs are not stored in this repository; scripts look them up at run time.
