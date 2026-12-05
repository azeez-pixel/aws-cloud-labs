export AWS_REGION=us-east-1
export AWS_DEFAULT_REGION=us-east-1
export ACCOUNT_ID=$(aws sts get-caller-identity --query Account --output text)
export BUCKET=w8lab-$ACCOUNT_ID
export POLICY_NAME=w8lab-s3-read-allowed
export POLICY_ARN=arn:aws:iam::$ACCOUNT_ID:policy/w8lab-s3-read-allowed
export CLI_ROLE=w8lab-cli-role
export CLI_ROLE_ARN=arn:aws:iam::$ACCOUNT_ID:role/w8lab-cli-role
export EC2_ROLE=w8lab-ec2-role
export PROFILE_NAME=w8lab-ec2-profile
export INSTANCE_NAME=w8lab-instance
export LT_NAME=w8lab-template
export ASG_NAME=w8lab-asg
export INSTANCE_ID=$(aws ec2 describe-instances --filters Name=tag:Name,Values=w8lab-instance Name=instance-state-name,Values=pending,running,stopping,stopped --query 'Reservations[0].Instances[0].InstanceId' --output text)
export SUBNET_ID=$(aws ec2 describe-instances --filters Name=tag:Name,Values=w8lab-instance Name=instance-state-name,Values=pending,running,stopping,stopped --query 'Reservations[0].Instances[0].SubnetId' --output text)
