output "name_servers" {
  description = "name servers"
  value       = aws_route53_zone.main.name_servers
}
