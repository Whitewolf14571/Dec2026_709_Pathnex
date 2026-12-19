# Mumbai VPC
resource "aws_vpc" "mumbai" {
  cidr_block           = "10.10.0.0/16"
  enable_dns_support   = true
  enable_dns_hostnames = true

  tags = {
    Name        = "pathnex-mumbai-vpc"
    Environment = "Day16"
    Region      = "Mumbai"
  }
}

# Virginia VPC
resource "aws_vpc" "virginia" {
  provider = aws.virginia

  cidr_block           = "10.20.0.0/16"
  enable_dns_support   = true
  enable_dns_hostnames = true

  tags = {
    Name        = "pathnex-virginia-vpc"
    Environment = "Day16"
    Region      = "Virginia"
  }
}
