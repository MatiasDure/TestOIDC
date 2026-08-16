variable "aws_region" {
  type        = string
  description = "AWS region for infrastructure deployment"
  default     = "eu-west-1"
}

variable "role_name" {
  type        = string
  description = "Name of the IAM role for GitHub Actions"
  default     = "gha-role-test"
}

variable "github_sub_claim" {
  type        = list(string)
  description = "GitHub Actions OIDC subject claim condition pattern"
  default     = [
        "repo:MatiasDure@91970565/TestOIDC@1335833814:*",
        "repo:matiasdure@91970565/TestOIDC@1335833814:*",
        "repo:MatiasDure/TestOIDC:*"
    ]
}