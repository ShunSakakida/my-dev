variable "prefix" {
  type        = string
  description = "resource prefix"
}

variable "bucket_regional_domain_name" {
  type        = string
  description = "bucket regional domain name"
}

variable "cloudfront_alias_domain_name" {
  type        = string
  description = "cloudfront domain name"
}

variable "acm_certificate_arn" {
  type        = string
  description = "acm certificate arn"
}
