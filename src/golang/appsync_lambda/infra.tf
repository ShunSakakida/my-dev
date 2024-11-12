terraform {
  backend "local" {}
}

provider "aws" {
  region                      = "ap-northeast-1"
  access_key                  = "mock_access_key"
  secret_key                  = "mock_secret_key"
#   s3_force_path_style         = true
  skip_credentials_validation = true
  skip_metadata_api_check     = true
  skip_requesting_account_id  = true
  endpoints {
    lambda     = "http://localhost:4566"
    appsync    = "http://localhost:4566"
    apigateway = "http://localhost:4566"
  }
}

resource "aws_lambda_function" "my_lambda_function" {
  function_name = "MyLambdaFunction"
  filename      = "bootstrap.zip"
  handler       = "bootstrap"
  runtime       = "provided.al2"
  role          = "arn:aws:iam::000000000000:role/lambda-ex"
  architectures = ["arm64"]
}

data "local_file" "graphql_schema" {
  filename = "./schema.graphql"
}

resource "aws_appsync_graphql_api" "my_appsync_api" {
  name                = "MyAppSyncAPI"
  authentication_type = "API_KEY"
  schema              = data.local_file.graphql_schema.content
}

resource "aws_appsync_datasource" "lambda_golang" {
  api_id           = aws_appsync_graphql_api.my_appsync_api.id
  name             = "lambda_golang"
  type             = "AWS_LAMBDA"
  lambda_config {
    function_arn = aws_lambda_function.my_lambda_function.arn
  }
  service_role_arn = "arn:aws:iam::000000000000:role/lambda-ex"
}

resource "aws_appsync_resolver" "greet_resolver" {
  api_id              = aws_appsync_graphql_api.my_appsync_api.id
  type                = "Query"
  field               = "greet"
  data_source         = aws_appsync_datasource.lambda_golang.name
  request_template    = file("./request-mapping-template.vtl")
  response_template   = file("./response-mapping-template.vtl")
}

resource "aws_appsync_api_key" "appsync_api_key" {
  api_id      = aws_appsync_graphql_api.my_appsync_api.id
  description = "appsync_api_key"
  expires     = timeadd(timestamp(), "8760h") # 1 year
}

resource "aws_apigatewayv2_api" "appsync_proxy" {
  name          = "AppSyncProxy"
  protocol_type = "HTTP"
}

resource "aws_apigatewayv2_integration" "http_proxy" {
  api_id             = aws_apigatewayv2_api.appsync_proxy.id
  integration_type   = "HTTP_PROXY"
  integration_uri    = "http://localhost.localstack.cloud:4566/graphql/${aws_appsync_graphql_api.my_appsync_api.id}"
  integration_method = "POST"
  payload_format_version = "1.0"
}

resource "aws_apigatewayv2_route" "graphql_route" {
  api_id    = aws_apigatewayv2_api.appsync_proxy.id
  route_key = "POST /graphql"
  target    = "integration/${aws_apigatewayv2_integration.http_proxy.id}"
}

resource "aws_apigatewayv2_stage" "dev_stage" {
  api_id     = aws_apigatewayv2_api.appsync_proxy.id
  name       = "dev"
}

resource "aws_apigatewayv2_domain_name" "my_domain" {
  domain_name = "my.graphql.local"
  domain_name_configuration {
    endpoint_type   = "REGIONAL"
    security_policy = "TLS_1_2"
    certificate_arn = "arn:aws:acm:ap-northeast-1:000000000000:certificate/your-certificate-id"
  }
}

resource "aws_apigatewayv2_api_mapping" "domain_mapping" {
  domain_name = aws_apigatewayv2_domain_name.my_domain.domain_name
  api_id      = aws_apigatewayv2_api.appsync_proxy.id
  stage       = aws_apigatewayv2_stage.dev_stage.name
}