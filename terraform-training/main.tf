terraform {
  required_version = ">= 1.5.0"
  required_providers {
    aws = {
      source = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = var.aws_region
  profile = "company-dev"
}

resource "random_string" "suffix" {
  length = 6
  special = false
  upper = false
}

module "s3_storage" {
  source = "./modules/S3"
  bucket_name = "${var.project_prefix}-data-bucket-${random_string.suffix.result}"
}

module "iam_security" {
  source = "./modules/iam"
  user_name = "${var.project_prefix}-worker-user"
  role_name = "${var.project_prefix}-s3-role"
  target_bucket_arn = module.s3_storage.bucket_arn
}