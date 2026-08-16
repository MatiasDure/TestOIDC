# 1. Github OIDC Provider
resource "aws_iam_openid_connect_provider" "github" {
    url = "https://token.actions.githubusercontent.com"
    client_id_list  = ["sts.amazonaws.com"]
    thumbprint_list = [
        "6938fd4d98bab03faadb97b34396831e3780aea1",
        "1c58a21d290d93f37b06828a2a2080a2b02e75e1"
    ]
}

# 2. IAM Role + Trust Policy
resource "aws_iam_role" "gha_test_role" {
    name = var.role_name

    assume_role_policy = jsonencode({
        Version = "2012-10-17"
        Statement = [
            {
                Action = "sts:AssumeRoleWithWebIdentity"
                Effect = "Allow"
                Principal = { Federated = aws_iam_openid_connect_provider.github.arn }
                Condition = {
                    StringEquals = { "token.actions.githubusercontent.com:aud": "sts.amazonaws.com" }
                    StringLike = { 
                        "token.actions.githubusercontent.com:sub": var.github_sub_claim
                    }
                }
            }
        ]
    })
}

# 3. Attach S3 ReadOnly Policy
resource "aws_iam_role_policy_attachment" "s3_read" {
    role = aws_iam_role.gha_test_role.name
    policy_arn = "arn:aws:iam::aws:policy/AmazonS3ReadOnlyAccess"
}