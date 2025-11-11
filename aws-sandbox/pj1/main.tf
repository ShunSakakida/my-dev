locals {
  project_name = "aws-sandbox-pj1"
}

module "enrich_lambda" {
  source = "./module/lambda"

  function_name = "${local.project_name}-enrichLambda"
  handler       = "index.lambda_handler"
  runtime       = "python3.11"
  filename      = "module/enrich_functions/enrich-lambda.zip"

  tags = {
    Project = local.project_name
    Type    = "enrich"
  }
}

module "target_lambda" {
  source = "./module/lambda"

  function_name = "${local.project_name}-targetLambda"
  handler       = "index.lambda_handler"
  runtime       = "python3.11"
  filename      = "module/target_lambda/target-lambda.zip"

  tags = {
    Project = local.project_name
    Type    = "target"
  }
}

module "dynamodb_table" {
  source = "./module/dynamodb"

  table_name = "${local.project_name}-table"

  billing_mode = "PAY_PER_REQUEST"

  tags = {
    Project = local.project_name
    Type    = "dynamodb"
  }
}

module "eventbridge_pipe" {
  source = "./module/eventbridge"

  pipe_name = "${local.project_name}-pipe"

  source_arn        = module.dynamodb_table.stream_arn
  enrich_lambda_arn = module.enrich_lambda.function_arn
  target_lambda_arn = module.target_lambda.function_arn

  tags = {
    Project = local.project_name
    Type    = "eventbridge-pipe"
  }
}