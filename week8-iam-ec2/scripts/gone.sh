T=$(curl -s -X PUT http://169.254.169.254/latest/api/token -H "X-aws-ec2-metadata-token-ttl-seconds: 21600")
MD=http://169.254.169.254/latest/meta-data
H="X-aws-ec2-metadata-token: $T"
START=$(date +%s)
for i in $(seq 1 60); do
  CODE=$(curl -s -o /dev/null -w "%{http_code}" -H "$H" $MD/iam/security-credentials/)
  [ "$CODE" != "200" ] && break
  sleep 5
done
echo "== Seconds waited for the role to disappear: $(( $(date +%s) - START )) (metadata HTTP code $CODE) =="
echo "== Same S3 read as before =="
aws s3 cp s3://BUCKET_NAME/allowed/hello.txt - --region us-east-1 2>&1
echo "== Done =="
true
