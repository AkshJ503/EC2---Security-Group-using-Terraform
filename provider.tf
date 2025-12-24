provider "aws" {
  region = var.aws_region
}

# WHY:
# Terraform ला सांगतो की AWS cloud वापरायचा आहे
# region variable वापरल्यामुळे same code dev/prod साठी reuse होतो
