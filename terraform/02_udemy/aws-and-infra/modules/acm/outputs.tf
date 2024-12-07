output "certificate_arn" {
  description = "certificate arn"
  value       = aws_acm_certificate.main.arn
}

output "domain_validation_options" {
  description = "domain validation options"
  value       = aws_acm_certificate.main.domain_validation_options
}
