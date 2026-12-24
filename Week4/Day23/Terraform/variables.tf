
variable "aws_region" {
  description = "AWS region for the serverless microservice"
  type        = string
  default     = "ap-south-1"
}

variable "project_name" {
  description = "Name prefix for Pathnex resources"
  type        = string
  default     = "pathnex-serverless"
}

variable "lambda_function_name" {
  description = "AWS Lambda function name"
  type        = string
  default     = "pathnex-lambda"
}

variable "api_stage" {
  description = "API Gateway deployment stage"
  type        = string
  default     = "dev"
}
