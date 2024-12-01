output "elastic_ip" {
  description = "The Elastic IP address"
  value       = module.ec2.elastic_ip
}