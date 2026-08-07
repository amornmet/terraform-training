resource "aws_s3_bucket" "this" {
  bucket = var.bucket_name

  tags = {
    Environment = var.environment
    ManagedBy = "Terraform"
  }
}

resource "aws_s3_bucket_public_access_block" "this" {
  bucket                    = aws_s3_bucket.this.id
  block_public_acls         = true
  block_public_policy       = true
  ignore_public_acls        = true
  restrict_public_buckets   = true
}

data "aws_iam_policy_document" "enforce_tls" {
  statement {
    sid     = "AllowSSLRequestsOnly"
    effect  = "Deny"

    principals {
      type          = "*"
      identifiers   = [ "*" ]
    }

    actions = [ "s3:*" ]

    resources = [
        aws_s3_bucket.this.arn,
        "${aws_s3_bucket.this.arn}/*"
    ]

    condition {
      test = "Bool"
      variable = "aws:SecureTransport"
      values = [ "false" ]
    }
  }
}

resource "aws_s3_bucket_policy" "this" {
  bucket = aws_s3_bucket.this.id
  policy = data.aws_iam_policy_document.enforce_tls.json

  depends_on = [ aws_s3_bucket_public_access_block.this ]
}