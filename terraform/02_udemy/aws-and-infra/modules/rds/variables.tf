variable "prefix" {
  type        = string
  description = "prefix"
}

variable "subnet_ids" {
  type        = list(string)
  description = "subnet ids"
}

variable "security_group_db_id" {
  type        = string
  description = "The ID of the security group for DB"
}
