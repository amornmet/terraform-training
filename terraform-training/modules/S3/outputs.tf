output "bucket_id" {
  value = aws_s3_bucket.this.id
  description = "ID / Name ของ S3 Bucket"
}

output "bucket_arn" {
  value = aws_s3_bucket.this.arn
  description = "ARN ของ S3 Bucket"
}