output "user_arn" {
  value = aws_iam_user.worker.arn
  description = "ARN ของ IAM User"
}

output "role_arn" {
  value = aws_iam_role.app_role.arn
  description = "ARN ของ IAM User"
}