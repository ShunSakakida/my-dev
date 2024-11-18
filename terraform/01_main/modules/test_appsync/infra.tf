resource "aws_appsync_graphql_api" "example" {
  name                = "aaa-example"
  authentication_type = "API_KEY"
}

output "api_id" {
  value = aws_appsync_graphql_api.example.id
}
