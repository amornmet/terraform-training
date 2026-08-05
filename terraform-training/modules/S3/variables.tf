variable "bucket_name" {
  description = "bucket-pliw-s3-tf"
  type = string
}

variable "environment" {
  description = "Environment name (e.g., dev, prod)"
  type = string
  default = "dev"
}