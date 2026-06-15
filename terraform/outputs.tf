output "resource_group_name" {
  description = "AWS Resource Group name"
  value       = aws_resourcegroups_group.devops_lab.name
}

output "virtual_network_id" {
  description = "VPC ID (Virtual Network)"
  value       = aws_vpc.devops_lab.id
}

output "virtual_network_cidr" {
  description = "VPC CIDR block"
  value       = aws_vpc.devops_lab.cidr_block
}

output "storage_account_name" {
  description = "S3 bucket name (Storage Account equivalent)"
  value       = aws_s3_bucket.devops_lab.id
}

output "storage_account_arn" {
  description = "S3 bucket ARN"
  value       = aws_s3_bucket.devops_lab.arn
}
