variable "prefix" {
  type        = string
  description = "resource prefix"
}

variable "bucket_regional_domain_name" {
  type        = string
  description = "bucket regional domain name"
}

variable "domain_name" {
  type        = string
  description = "domain name"
}

variable "domain_validation_options" {
  type        = list(any)
  description = "domain validation options"
}
