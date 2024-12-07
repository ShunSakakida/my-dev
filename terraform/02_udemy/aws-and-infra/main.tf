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

  # ACMのドメイン検証のCNAMEレコードを作成
  domain_validation_options = module.acm.domain_validation_options
  # CloudFrontのCNAMEレコードを作成
  cloudfront_alias_domain_name = local.cloudfront_alias_domain_name
  cloudfront_distribution_domain_name = module.cloudfront.cloudfront_distribution_domain_name
}

module "rds" {
  source    = "./modules/rds"
  prefix    = local.prefix
  subnet_ids = [module.vpc.private_subnet_id, module.vpc.private_subnet_id2]
  security_group_db_id = module.ec2.security_group_db_id
}

# ================================================
# S3に画像を格納
# CloudFrontから配信して高速化：サブドメイン（static.）
# ================================================

module "s3" {
  source    = "./modules/s3"
  prefix    = local.prefix
}

# ================================================
# ACMのドメイン検証はroute53にCNAMEレコードを作成
# ================================================

module "acm" {
  source    = "./modules/acm"
  domain_name = local.domain_name
}

module "cloudfront" {
  source    = "./modules/cloudfront"
  prefix    = local.prefix
  bucket_regional_domain_name = module.s3.bucket_regional_domain_name
  cloudfront_alias_domain_name = local.cloudfront_alias_domain_name
  acm_certificate_arn = module.acm.certificate_arn
}


# ================================================
# AMIを作成
# ================================================

module "ami" {
  source    = "./modules/ami"
  prefix    = local.prefix
  instance_id = module.ec2.instance_id
}
