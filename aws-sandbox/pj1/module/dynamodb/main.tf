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

  # Enable DynamoDB Stream
  stream_enabled   = true
  stream_view_type = "NEW_AND_OLD_IMAGES"

  tags = local.common_tags
}
