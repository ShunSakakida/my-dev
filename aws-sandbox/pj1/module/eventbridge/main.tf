# ---------------------------------------------------------------------------
# IAM Role for EventBridge Pipe
# ---------------------------------------------------------------------------

# Trust policy for EventBridge Pipe
data "aws_iam_policy_document" "pipe_assume_role" {
  statement {
    effect = "Allow"
    principals {
      type        = "Service"
      identifiers = ["pipes.amazonaws.com"]
    }
    actions = ["sts:AssumeRole"]
  }
}

resource "aws_iam_role" "pipe_role" {
  name               = "${local.pipe_name}-role"
  assume_role_policy = data.aws_iam_policy_document.pipe_assume_role.json

  tags = local.common_tags
}

# Policy for reading from DynamoDB stream
data "aws_iam_policy_document" "pipe_source_policy" {
  statement {
    effect = "Allow"
    actions = [
      "dynamodb:DescribeStream",
      "dynamodb:GetRecords",
      "dynamodb:GetShardIterator",
      "dynamodb:ListStreams"
    ]
    resources = [var.source_arn]
  }
}

resource "aws_iam_role_policy" "pipe_source" {
  name   = "${local.pipe_name}-source-policy"
  role   = aws_iam_role.pipe_role.id
  policy = data.aws_iam_policy_document.pipe_source_policy.json
}

# Policy for invoking Lambda functions
data "aws_iam_policy_document" "pipe_target_policy" {
  statement {
    effect = "Allow"
    actions = [
      "lambda:InvokeFunction"
    ]
    resources = [
      var.enrich_lambda_arn,
      var.target_lambda_arn
    ]
  }
}

resource "aws_iam_role_policy" "pipe_target" {
  name   = "${local.pipe_name}-target-policy"
  role   = aws_iam_role.pipe_role.id
  policy = data.aws_iam_policy_document.pipe_target_policy.json
}

# ---------------------------------------------------------------------------
# Create EventBridge Pipe
# ---------------------------------------------------------------------------

resource "aws_pipes_pipe" "eventbridge_pipe" {
  name     = local.pipe_name
  role_arn = aws_iam_role.pipe_role.arn
  source   = var.source_arn

  # Source parameters for DynamoDB stream
  source_parameters {
    dynamodb_stream_parameters {
      starting_position = "LATEST"
      batch_size       = 10
    }
  }

  # Enrichment: enrich Lambda
  enrichment = var.enrich_lambda_arn

  # Target: target Lambda
  target = var.target_lambda_arn

  tags = local.common_tags
}

# ---------------------------------------------------------------------------
# Lambda Permissions for EventBridge Pipe
# ---------------------------------------------------------------------------

resource "aws_lambda_permission" "allow_pipe_enrich" {
  statement_id  = "AllowExecutionFromEventBridgePipe"
  action        = "lambda:InvokeFunction"
  function_name = var.enrich_lambda_arn
  principal     = "pipes.amazonaws.com"
  source_arn    = aws_pipes_pipe.eventbridge_pipe.arn
}

resource "aws_lambda_permission" "allow_pipe_target" {
  statement_id  = "AllowExecutionFromEventBridgePipe"
  action        = "lambda:InvokeFunction"
  function_name = var.target_lambda_arn
  principal     = "pipes.amazonaws.com"
  source_arn    = aws_pipes_pipe.eventbridge_pipe.arn
}

