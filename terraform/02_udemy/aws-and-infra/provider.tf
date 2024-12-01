terraform {
  backend "s3" {
    bucket = "kst-sakakida-tf-for-state"
    key    = "terraform/state/udemy/aws-and-infra.tfstate"
    region = "ap-northeast-1"
    dynamodb_table = "kst-sakakida-tf-for-state"
    encrypt        = true
  }

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 4.0"
    }
  }
}

provider "aws" {
  region = "ap-northeast-1"
}
