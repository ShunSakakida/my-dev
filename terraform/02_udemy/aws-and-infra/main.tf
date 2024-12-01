module "vpc" {
  source = "./modules/vpc"
  prefix = local.prefix
}

