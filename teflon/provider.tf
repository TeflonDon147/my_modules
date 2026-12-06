terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "5.81.0"
    }
  }
    backend "s3" {
      bucket         = "maya-diana-bucket"
      key            = "module/terraform.tfstate"
      region         = "us-east-1"
      #dynamodb_table = "teflon_lock"
  }
}

provider "aws" {
  region = var.region
}