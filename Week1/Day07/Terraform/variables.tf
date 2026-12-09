variable "aws_region" {
  description = "AWS region for Day07 infrastructure"
  type        = string
  default     = "ap-southeast-2"
}

variable "vpc_id" {
  description = "Existing VPC ID"
  type        = string
  default     = "vpc-0daa167e4ae2d42bc"
}

variable "subnet_id" {
  description = "Existing public subnet ID"
  type        = string
  default     = "subnet-09ac65fb81d4b86be"
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t3.micro"
}
