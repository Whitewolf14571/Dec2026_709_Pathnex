variable "aws_region" {
  description = "AWS deployment region"
  type        = string
  default     = "ap-southeast-2"
}

variable "aws_project_name" {
  description = "AWS project identifier"
  type        = string
  default     = "pathnex-day17"
}

variable "azure_location" {
  description = "Azure deployment region"
  type        = string
  default     = "Central India"
}

variable "azure_resource_group_name" {
  description = "Azure resource group name"
  type        = string
  default     = "pathnex-day17-rg"
}

variable "gcp_project_id" {
  description = "Existing Google Cloud project ID"
  type        = string
  default     = "replace-with-your-gcp-project-id"
}

variable "gcp_region" {
  description = "Google Cloud deployment region"
  type        = string
  default     = "asia-south1"
}

variable "environment" {
  description = "Deployment environment"
  type        = string
  default     = "development"
}
