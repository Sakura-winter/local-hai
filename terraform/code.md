# aws sts get-caller-identity

# Now Create S3 bucket to store state

aws s3api create-bucket --bucket local-hai-tfstate-<yourname> \
  --region ap-south-1 \
  --create-bucket-configuration LocationConstraint=ap-south-1

aws s3api put-bucket-versioning --bucket local-hai-tfstate-<yourname> \
  --versioning-configuration Status=Enabled