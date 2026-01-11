terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.26.0"
    }
  }
}

provider "aws" {
  profile = "tanzil-engineer"
  region  = "eu-west-1"
}