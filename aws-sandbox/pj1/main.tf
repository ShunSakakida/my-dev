locals {
  project_name = "aws-sandbox-pj1"
}

module "enrich_lambda" {
    source = "./module/enrich_lambda"

    function_name = "${local.project_name}-enrichLambda"
    handler = "index.handler"
    runtime = "python3.11"
      filename      = "lambda-functions/enrich-lambda.zip"  # 後で実際のファイルに置き換える
  
  tags = {
    Project = local.project_name
    Type    = "enrich"
  }
}