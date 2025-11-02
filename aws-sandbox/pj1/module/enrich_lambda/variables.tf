variable "function_name" {
    default = "name of the lambda function"
    type = string
}

# variable "handler" {
#   description = "Lambda function handler"
#   type        = string
#   default     = "index.handler"
# }

# variable "runtime" {
#   description = "Lambda runtime"
#   type        = string
#   default     = "python3.11"
# }

# variable "filename" {
#   description = "Path to the Lambda function ZIP file"
#   type        = string
# }

# variable "timeout" {
#   description = "Lambda function timeout in seconds"
#   type        = number
#   default     = 30
# }

# variable "memory_size" {
#   description = "Lambda function memory size in MB"
#   type        = number
#   default     = 128
# }

variable "tags" {
  description = "Tags to apply to resources"
  type        = map(string)
  default     = {}
}