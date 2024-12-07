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
