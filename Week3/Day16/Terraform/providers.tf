terraform {
  required_version = ">= 1.5.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
}

# Primary AWS region: Mumbai
provider "aws" {
  region = "ap-south-1"
}

# Secondary AWS region: Virginia
provider "aws" {
  alias  = "virginia"
  region = "us-east-1"
}
