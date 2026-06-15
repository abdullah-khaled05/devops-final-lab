variable "aws_region" {
  description = "AWS region for infrastructure"
  type        = string
  default     = "us-east-1"
}

variable "aws_profile" {
  description = "AWS CLI profile name for the target account"
  type        = string
  default     = "Malaha Khan"
}

variable "project_name" {
  description = "Project name used for resource naming and tags"
  type        = string
  default     = "devops-final-lab"
}

variable "vpc_cidr" {
  description = "CIDR block for the VPC"
  type        = string
  default     = "10.0.0.0/16"
}

variable "storage_bucket_name" {
  description = "Globally unique S3 bucket name"
  type        = string
  default     = "myunique-devops-lab-2026"
}
