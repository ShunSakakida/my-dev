variable "domain_name" {
  type        = string
  description = "domain name"
}

variable "server_ip" {
  type        = string
  description = "server ip"
}

variable "domain_validation_options" {
  type        = list(any)
  description = "domain validation options"
}

# 
# cloudfrontのエイリアスドメイン名
# 独自ドメインのサブドメインなど
variable "cloudfront_alias_domain_name" {
  type        = string
  description = "cloudfront alias domain name"
  # example     = "static.mydev-webkida.com"
}

# オリジンのドメイン名
variable "cloudfront_distribution_domain_name" {
  type        = string
  description = "origin domain name"
  # example = "d1234567890.cloudfront.net"
}
