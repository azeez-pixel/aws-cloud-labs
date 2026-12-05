T=$(curl -s -X PUT http://169.254.169.254/latest/api/token -H "X-aws-ec2-metadata-token-ttl-seconds: 21600")
MD=http://169.254.169.254/latest/meta-data
H="X-aws-ec2-metadata-token: $T"
for i in $(seq 1 60); do
  CODE=$(curl -s -o /dev/null -w "%{http_code}" -H "$H" $MD/iam/security-credentials/)
  [ "$CODE" = "200" ] && break
  sleep 5
done
ROLE=$(curl -s -H "$H" $MD/iam/security-credentials/)
echo "== 1. Role offered by the instance metadata service: $ROLE =="
echo "== 2. Identity used by the AWS CLI on the instance =="
aws sts get-caller-identity --region us-east-1 --query Arn --output text
echo "== 3. Read the allowed object =="
aws s3 cp s3://BUCKET_NAME/allowed/hello.txt - --region us-east-1
echo "== 4. Read outside the allowed prefix (expected to fail) =="
aws s3 cp s3://BUCKET_NAME/private/secret.txt - --region us-east-1 2>&1
echo "== 5. Credentials files on disk =="
ls -la /root/.aws /home/ec2-user/.aws 2>&1
echo "== 6. Temporary credential metadata, secrets filtered out =="
curl -s -H "$H" $MD/iam/security-credentials/$ROLE | grep -E '"(Code|Type|LastUpdated|Expiration)"'
echo "== Done =="
true
