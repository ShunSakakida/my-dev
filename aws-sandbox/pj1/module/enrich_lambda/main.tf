
# ---------------------------------------------------------------------------
# Set trust policy for lambda role
# ---------------------------------------------------------------------------

# Only defining policy content here
data "aws_iam_policy_document" "lambda_assume_role" {
  statement {
    effect = "Allow"
    principals {
      type        = "Service"
      identifiers = ["lambda.amazonaws.com"]
    }
    actions = ["sts:AssumeRole"]
  }
}

# Create lambda role
resource "aws_iam_role" "lambda_execution_role" {
    name = "${local.function_name}-execution-role"
    # Associate trust policy with the role
    assume_role_policy = data.aws_iam_policy_document.lambda_assume_role.json
}


# ---------------------------------------------------------------------------
# Set permission policy for lambda role
# ---------------------------------------------------------------------------

resource "aws_iam_role_policy_attachment" "lambda_basic" {
  role       = aws_iam_role.lambda_execution_role.name
  # Attach the AWS managed policy that gives Lambda basic execution permissions (logs, etc.)
  policy_arn = "arn:aws:iam::aws:policy/service-role/AWSLambdaBasicExecutionRole"
}
