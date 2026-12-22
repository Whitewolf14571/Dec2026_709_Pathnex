variable "aws_region" {
  description = "AWS region for the security group"
  type        = string
  default     = "ap-south-1"
}

variable "admin_cidr" {
  description = "Administrator public IP range in CIDR notation"
  type        = string

  validation {
    condition     = can(cidrnetmask(var.admin_cidr))
    error_message = "admin_cidr must be a valid IPv4 CIDR range."
  }
}