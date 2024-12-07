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

module "route53" {
  source    = "./modules/route53"
  domain_name = local.domain_name
  server_ip   = module.ec2.elastic_ip
  # acmのドメイン検証オプションを取得
  domain_validation_options = module.acm.domain_validation_options
}

module "rds" {
  source    = "./modules/rds"
  prefix    = local.prefix
  subnet_ids = [module.vpc.private_subnet_id, module.vpc.private_subnet_id2]
  security_group_db_id = module.ec2.security_group_db_id
}

module "s3" {
  source    = "./modules/s3"
  prefix    = local.prefix
}

module "acm" {
  source    = "./modules/acm"
  domain_name = local.domain_name
}

module "cloudfront" {
  source    = "./modules/cloudfront"
  prefix    = local.prefix
  bucket_regional_domain_name = module.s3.bucket_regional_domain_name
  domain_name = local.domain_name
}
