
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

# Lambda execution role
resource "aws_iam_role" "lambda_role" {
  name = "${var.project_name}-lambda-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Effect = "Allow"
      Principal = {
        Service = "lambda.amazonaws.com"
      }
      Action = "sts:AssumeRole"
    }]
  })
}

resource "aws_iam_role_policy_attachment" "lambda_basic_execution" {
  role       = aws_iam_role.lambda_role.name
  policy_arn = "arn:aws:iam::aws:policy/service-role/AWSLambdaBasicExecutionRole"
}

# Lambda function
resource "aws_lambda_function" "microservice" {
  function_name = var.lambda_function_name
  role          = aws_iam_role.lambda_role.arn
  runtime       = "python3.12"
  handler       = "lambda_function.lambda_handler"
  filename      = "${path.module}/../lambda/lambda.zip"

  source_code_hash = filebase64sha256(
    "${path.module}/../lambda/lambda.zip"
  )

  depends_on = [
    aws_iam_role_policy_attachment.lambda_basic_execution
  ]
}

# API Gateway REST API
resource "aws_api_gateway_rest_api" "microservice_api" {
  name        = "${var.project_name}-api"
  description = "API Gateway for Pathnex Lambda microservice"
}

resource "aws_api_gateway_resource" "microservice_resource" {
  rest_api_id = aws_api_gateway_rest_api.microservice_api.id
  parent_id   = aws_api_gateway_rest_api.microservice_api.root_resource_id
  path_part   = "microservice"
}

resource "aws_api_gateway_method" "microservice_method" {
  rest_api_id   = aws_api_gateway_rest_api.microservice_api.id
  resource_id   = aws_api_gateway_resource.microservice_resource.id
  http_method   = "GET"
  authorization = "NONE"
}

resource "aws_api_gateway_integration" "lambda_integration" {
  rest_api_id             = aws_api_gateway_rest_api.microservice_api.id
  resource_id             = aws_api_gateway_resource.microservice_resource.id
  http_method             = aws_api_gateway_method.microservice_method.http_method
  integration_http_method = "POST"
  type                    = "AWS_PROXY"
  uri                     = aws_lambda_function.microservice.invoke_arn
}

# Allow API Gateway to invoke Lambda
resource "aws_lambda_permission" "api_gateway_permission" {
  statement_id  = "AllowAPIGatewayInvoke"
  action        = "lambda:InvokeFunction"
  function_name = aws_lambda_function.microservice.function_name
  principal     = "apigateway.amazonaws.com"

  source_arn = "${aws_api_gateway_rest_api.microservice_api.execution_arn}/*/GET/microservice"
}

resource "aws_api_gateway_deployment" "microservice_deployment" {
  rest_api_id = aws_api_gateway_rest_api.microservice_api.id

  triggers = {
    redeployment = sha1(jsonencode([
      aws_api_gateway_resource.microservice_resource.id,
      aws_api_gateway_method.microservice_method.id,
      aws_api_gateway_integration.lambda_integration.id
    ]))
  }

  depends_on = [
    aws_api_gateway_integration.lambda_integration
  ]

  lifecycle {
    create_before_destroy = true
  }
}

resource "aws_api_gateway_stage" "microservice_stage" {
  deployment_id = aws_api_gateway_deployment.microservice_deployment.id
  rest_api_id   = aws_api_gateway_rest_api.microservice_api.id
  stage_name    = var.api_stage
}
