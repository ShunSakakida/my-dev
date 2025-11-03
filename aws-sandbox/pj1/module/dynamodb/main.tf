# ---------------------------------------------------------------------------
# Create DynamoDB Table
# ---------------------------------------------------------------------------

resource "aws_dynamodb_table" "dynamodb_table" {
  name         = local.table_name
  billing_mode = var.billing_mode

  # Partition key (PK)
  hash_key = "PK"

  # Sort key (SK)
  range_key = "SK"

  # Attributes
  attribute {
    name = "PK"
    type = "S"
  }

  attribute {
    name = "SK"
    type = "S"
  }

  tags = local.common_tags
}
