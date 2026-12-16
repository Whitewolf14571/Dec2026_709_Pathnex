
terraform {
  required_version = ">= 1.5.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
}

provider "aws" {
  region = var.aws_region
}

resource "aws_vpc" "pathnex_vpc" {
  cidr_block           = var.vpc_cidr
  enable_dns_support   = true
  enable_dns_hostnames = true

  tags = {
    Name        = "Pathnex-Day11-VPC"
    Environment = var.environment
  }
}

resource "aws_subnet" "public" {
  vpc_id                  = aws_vpc.pathnex_vpc.id
  cidr_block              = var.public_subnet_cidr
  map_public_ip_on_launch = true

  tags = {
    Name = "Pathnex-Public-Subnet"
  }
}

resource "aws_subnet" "private" {
  vpc_id     = aws_vpc.pathnex_vpc.id
  cidr_block = var.private_subnet_cidr

  tags = {
    Name = "Pathnex-Private-Subnet"
  }
}

resource "aws_internet_gateway" "pathnex_igw" {
  vpc_id = aws_vpc.pathnex_vpc.id

  tags = {
    Name = "Pathnex-IGW"
  }
}

resource "aws_security_group" "web_sg" {
  name        = "pathnex-web-sg"
  description = "Allow HTTP and HTTPS traffic"
  vpc_id      = aws_vpc.pathnex_vpc.id

  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    from_port   = 443
    to_port     = 443
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "Pathnex-Web-SG"
  }
}
