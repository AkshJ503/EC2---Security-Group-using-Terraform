terraform {
  backend "s3" {
    bucket         = "akshay-terraform-state"
    key            = "ec2/dev/terraform.tfstate"
    region         = "ap-south-1"
    dynamodb_table = "terraform-lock"
    encrypt        = true
  }
}

# WHY:
# terraform.tfstate local machine वर न ठेवता S3 मध्ये ठेवतो
# Team collaboration safe
# S3 versioning = rollback
# DynamoDB = state locking (no concurrent apply)
