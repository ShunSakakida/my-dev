module "vpc" {
    source = "./modules/vpc"
    prefix = local.identifier
}