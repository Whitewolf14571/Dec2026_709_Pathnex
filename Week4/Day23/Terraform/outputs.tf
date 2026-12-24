
output "lambda_function_name" {
  description = "Deployed Lambda function name"
  value       = aws_lambda_function.microservice.function_name
}

output "lambda_function_arn" {
  description = "Lambda function ARN"
  value       = aws_lambda_function.microservice.arn
}

output "api_gateway_url" {
  description = "API Gateway endpoint URL"
  value       = "${aws_api_gateway_stage.microservice_stage.invoke_url}/microservice"
}
