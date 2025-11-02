locals {
  project_name = "aws-sandbox-pj1"
}

module "enrich_lambda" {
    source = "./module/enrich_lambda"

    function_name = "${local.project_name}-enrichLambda"
    handler       = "index.lambda_handler"
    runtime       = "python3.11"
    filename      = "lambda_functions/enrich-lambda.zip"
  
    tags = {
        Project = local.project_name
        Type    = "enrich"
    }
}