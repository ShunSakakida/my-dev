output "elastic_ip" {
  description = "The Elastic IP address"
  value       = module.ec2.elastic_ip
}

output "name_servers" {
  description = "name servers"
  value       = module.route53.name_servers
}

output "private_subnet_id" {
  value = module.vpc.private_subnet_id
}

output "private_subnet_id2" {
  value = module.vpc.private_subnet_id2
}

output "bucket_regional_domain_name" {
  description = "bucket regional domain name"
  value       = module.s3.bucket_regional_domain_name
}

output "certificate_arn" {
  description = "certificate arn"
  value       = module.acm.certificate_arn
}

output "domain_validation_options" {
  description = "domain validation options"
  value       = module.acm.domain_validation_options
}
