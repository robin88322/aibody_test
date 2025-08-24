provider "aws" {
  region  = "us-east-1"
  profile = "account1"
}

terraform {
  backend "s3" {
    bucket  = "terraform-backend-bucket-381491855093"
    key     = "prod/terraform.tfstate"
    region  = "us-east-1"
    encrypt = true
    profile = "account1"
  }
}
