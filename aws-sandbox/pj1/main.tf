locals {
  project_name = "aws-sandbox-pj1"
}

module "enrich_lambda" {
    source = "./module/enrich_lambda"

    function_name = "${local.project_name}-enrichLambda"
}