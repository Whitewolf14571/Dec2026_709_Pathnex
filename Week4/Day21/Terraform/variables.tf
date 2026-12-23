
variable "primary_region" {
  description = "AWS primary region"
  type        = string
  default     = "ap-southeast-2"
}

variable "dr_region" {
  description = "AWS disaster recovery region"
  type        = string
  default     = "ap-south-1"
}

variable "primary_bucket_name" {
  description = "Globally unique primary backup bucket name"
  type        = string
  default     = "pathnex-day21-primary-311051752817"
}

variable "dr_bucket_name" {
  description = "Globally unique disaster recovery bucket name"
  type        = string
  default     = "pathnex-day21-dr-311051752817"
}
