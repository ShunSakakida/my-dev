output "pipe_name" {
  description = "Name of the EventBridge pipe"
  value       = aws_pipes_pipe.eventbridge_pipe.name
}

output "pipe_arn" {
  description = "ARN of the EventBridge pipe"
  value       = aws_pipes_pipe.eventbridge_pipe.arn
}

