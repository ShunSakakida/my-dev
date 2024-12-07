output "elastic_ip" {
  description = "The Elastic IP address"
  value       = aws_eip.main.public_ip
}

output "security_group_db_id" {
  description = "The ID of the security group for DB"
  value       = aws_security_group.db.id
}

output "instance_id" {
  description = "The ID of the instance"
  value       = aws_instance.main.id
}
