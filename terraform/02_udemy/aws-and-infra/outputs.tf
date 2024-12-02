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
