output "elastic_ip" {
  description = "The Elastic IP address"
  value       = module.ec2.elastic_ip
}

output "name_servers" {
  description = "name servers"
  value       = module.route53.name_servers
}
