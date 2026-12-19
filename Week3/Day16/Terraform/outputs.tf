output "mumbai_vpc_id" {
  description = "VPC ID in Mumbai region"
  value       = aws_vpc.mumbai.id
}

output "virginia_vpc_id" {
  description = "VPC ID in Virginia region"
  value       = aws_vpc.virginia.id
}

output "mumbai_vpc_cidr" {
  value = aws_vpc.mumbai.cidr_block
}

output "virginia_vpc_cidr" {
  value = aws_vpc.virginia.cidr_block
}
