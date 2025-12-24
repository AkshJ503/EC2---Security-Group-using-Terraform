variable "aws_region" {
  default = "ap-south-1"
}

variable "instance_type" {
  default = "t2.micro"
}

variable "key_name" {
  description = "SSH access key pair name"
}

# WHY:
# Hardcoding टाळण्यासाठी variables वापरतो
# Different environment मध्ये values change करता येतात
