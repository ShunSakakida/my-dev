module "vpc" {
  source = "./modules/vpc"
  prefix = local.prefix
}

module "ec2" {
  source    = "./modules/ec2"
  prefix    = local.prefix
  vpc_id    = module.vpc.vpc_id
  subnet_id = module.vpc.public_subnet_id
}