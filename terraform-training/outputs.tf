output "s3_bucket_name" {
  value = module.s3_storage.bucket_id
  description = "ชื่อ S3 ที่สร้างขึ้น"
}

output "iam_role_arn" {
  value = module.iam_security.role_arn
  description = "ARN ของ IAM Role ที่สร้างขึ้น"
}

output "iam_user_arn" {
  value = module.iam_security.user_arn
  description = "ARN ของ IAM User ที่สร้างขึ้น"
}