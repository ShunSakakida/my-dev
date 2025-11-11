variable "pipe_name" {
  description = "Name of the EventBridge pipe"
  type        = string
}

variable "source_arn" {
  description = "ARN of the source (DynamoDB stream)"
  type        = string
}

variable "enrich_lambda_arn" {
  description = "ARN of the enrich Lambda function"
  type        = string
}

variable "target_lambda_arn" {
  description = "ARN of the target Lambda function"
  type        = string
}

variable "tags" {
  description = "Tags to apply to resources"
  type        = map(string)
  default     = {}
}

