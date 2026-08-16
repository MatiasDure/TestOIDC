output "gha_role_arn" {
  description = "ARN of the created IAM role to copy into GitHub Actions workflows"
  value       = aws_iam_role.gha_test_role.arn
}

output "oidc_provider_arn" {
  description = "ARN of the created GitHub OIDC Provider"
  value       = aws_iam_openid_connect_provider.github.arn
}