variable "user_name" {
  description   = "ชื่อของ IAM User"
  type          = string
}

variable "role_name" {
  description   = "ชื่อของ IAM Role"
  type          = string
}

variable "target_bucket_arn" {
  description   = "ARN ของ S3 Bucket ที่ต้องการให้ Role เข้าถึงได้"
  type          = string
}