variable "bucket_name" {
  description = "ชื่อของ S3 Bucket (ต้องไม่ซ้ำทั่วโลก)"
  type = string
}

variable "environment" {
  description = "Environment name (e.g., dev, prod)"
  type = string
  default = "dev"
}