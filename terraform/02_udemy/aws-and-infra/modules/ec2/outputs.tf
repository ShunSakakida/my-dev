output "elastic_ip" {
  description = "The Elastic IP address"
  value       = aws_eip.main.public_ip
}