provider "aws" {
  region = var.aws_region
}

resource "aws_vpc" "pathnex_vpc" {
  cidr_block           = "10.20.0.0/16"
  enable_dns_support   = true
  enable_dns_hostnames = true

  tags = {
    Name        = "${var.aws_project_name}-vpc"
    Environment = var.environment
    Project     = "Pathnex-Day17"
  }
}
