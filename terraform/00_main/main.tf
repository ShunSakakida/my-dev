module "vpc" {
  source = "./modules/vpc"
  prefix = local.identifier
}

module "ec2" {
  source = "./modules/ec2"
  prefix = local.identifier
  subnet_id = module.vpc.subnet_id
  security_groups = [ module.vpc.vpc_security_group_id ]
}