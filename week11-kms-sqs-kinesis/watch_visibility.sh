echo "Receive 1 (long polling):"
aws sqs receive-message --queue-url "$Q_URL" --wait-time-seconds 10 --message-system-attribute-names ApproximateReceiveCount --query 'Messages[0].[Body,Attributes.ApproximateReceiveCount]' --output text
echo "Try again at once (the message should be hidden):"
aws sqs receive-message --queue-url "$Q_URL" --wait-time-seconds 0 --query 'Messages[0].Body' --output text
echo "Polling until the visibility timeout expires:"
until OUT=$(aws sqs receive-message --queue-url "$Q_URL" --wait-time-seconds 1 --message-system-attribute-names ApproximateReceiveCount --query 'Messages[0].[Body,Attributes.ApproximateReceiveCount]' --output text) && [ "$OUT" != "None" ]; do echo "  still hidden"; done
echo "Receive 2 (the message reappeared):"
echo "$OUT"
