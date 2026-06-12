terraform {
    required_providers {
        aws = {
            source = "hashicorp/aws"
            version = "~> 5.0"
        }
    }
}

provider "aws" {
    region = "us-east-1"
    access_key = "test"
    secret_key = "test"
    skip_credentials_validation = true
    skip_metadata_api_check = true
    skip_requesting_account_id = true
    s3_use_path_style = true
    shared_config_files = []
    shared_credentials_files = []

    endpoints {
        s3 = "http://localhost:4566"
        dynamodb = "http://localhost:4566"
        lambda = "http://localhost:4566"
        sqs = "http://localhost:4566"
        sns = "http://localhost:4566"
        iam = "http://localhost:4566"
        sts = "http://localhost:4566"
    }
}

variable "bucket_name" {
    description = "Name of the S3 bucket"
    type = string
    default = "my-terraform-learning-bucket"
}

resource "aws_s3_bucket" "my_first_bucket" {
    bucket = var.bucket_name
}

output "bucket_arn" {
    value = aws_s3_bucket.my_first_bucket.arn
}

output "bucket_name" {
    value = aws_s3_bucket.my_first_bucket.bucket
}