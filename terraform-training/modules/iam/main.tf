resource "aws_iam_user" "worker" {
  name = var.user_name

  tags = {
    ManagedBy = "Terraform"
  }
}

data "aws_iam_policy_document" "assume_role_trust" {
  statement {
    effect  = "Allow"
    actions = [ "sts:AssumeRole" ]

    principals {
      type = "AWS"
      identifiers = [ aws_iam_user.worker.arn ]
    }
  }
}

resource "aws_iam_role" "app_role" {
  name                  = var.role_name
  assume_role_policy    = data.aws_iam_policy_document.assume_role_trust.json
}

data "aws_iam_policy_document" "s3_access" {
  statement {
    effect  = "Allow"
    actions = [ 
        "s3:istBucket",
        "s3:GetObject",
        "s3:PutObject",
        "s3:DeleteObject"
     ]
     resources = [ 
        var.target_bucket_arn,
        "${var.target_bucket_arn}/*"
      ]
  }
}

resource "aws_iam_policy" "s3_access_policy" {
  name = "${var.role_name}-s3-policy"
  description = "Policy allowing access to specific S3 Bucket"
  policy = data.aws_iam_policy_document.s3_access.json
}

resource "aws_iam_role_policy_attachment" "attach_s3_policy" {
  role = aws_iam_role.app_role.name
  policy_arn = aws_iam_policy.s3_access_policy.arn
}