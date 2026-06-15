terraform {
  required_version = ">= 1.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region  = var.aws_region
  profile = var.aws_profile
}

# Resource Group (AWS Resource Groups)
resource "aws_resourcegroups_group" "devops_lab" {
  name = "${var.project_name}-resource-group"

  resource_query {
    query = jsonencode({
      ResourceTypeFilters = ["AWS::AllSupported"]
      TagFilters = [{
        Key    = "Project"
        Values = [var.project_name]
      }]
    })
  }

  tags = {
    Project = var.project_name
    Lab     = "devops-final-lab"
  }
}

# Virtual Network (AWS VPC)
resource "aws_vpc" "devops_lab" {
  cidr_block           = var.vpc_cidr
  enable_dns_hostnames = true
  enable_dns_support   = true

  tags = {
    Name    = "${var.project_name}-vnet"
    Project = var.project_name
    Lab     = "devops-final-lab"
  }
}

# Storage Account (AWS S3 Bucket)
resource "aws_s3_bucket" "devops_lab" {
  bucket = var.storage_bucket_name

  tags = {
    Name    = "${var.project_name}-storage"
    Project = var.project_name
    Lab     = "devops-final-lab"
  }
}

resource "aws_s3_bucket_versioning" "devops_lab" {
  bucket = aws_s3_bucket.devops_lab.id

  versioning_configuration {
    status = "Enabled"
  }
}

resource "aws_s3_bucket_server_side_encryption_configuration" "devops_lab" {
  bucket = aws_s3_bucket.devops_lab.id

  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
}
