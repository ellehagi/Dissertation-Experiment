provider "aws" {
  region = "eu-west-2"
}

resource "aws_iam_policy" "insecure_policy" {
  name        = "insecure-healthcare-policy"
  description = "Highest privilege policy for insecure baseline"

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect = "Allow"
        Action = [
          "*"
        ]
        Resource = "*"
      }
    ]
  })
}