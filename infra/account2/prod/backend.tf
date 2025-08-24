provider "aws" {
  region  = "us-east-1"
  profile = "account2"
}

terraform {
  backend "s3" {
    bucket  = "terraform-backend-bucket-341495455597"
    key     = "prod/terraform.tfstate"
    region  = "us-east-1"
    encrypt = true
    profile = "account2"
  }
}
