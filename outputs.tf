output "vpc_id" {
  description = "ID of the created VPC"
  value       = module.networking.vpc_id
}

output "public_subnet_ids" {
  description = "IDs of the public subnets"
  value       = module.networking.public_subnet_ids
}

output "internet_gateway_id" {
  description = "Internet Gateway ID"
  value       = module.networking.internet_gateway_id
}

output "route_table_id" {
  description = "Public route table ID"
  value       = module.networking.route_table_id
}

output "ec2_instance_id" {
  description = "EC2 instance ID"
  value       = module.compute.instance_id
}

output "elastic_ip" {
  description = "Elastic IP address"
  value       = module.compute.elastic_ip
}

output "application_url" {
  description = "Application URL"
  value       = "http://${module.compute.elastic_ip}"
}

output "security_group_id" {
  description = "Security group ID"
  value       = module.compute.security_group_id
}

output "instance_profile" {
  description = "IAM instance profile name"
  value       = module.compute.instance_profile
}

output "s3_bucket_name" {
  description = "S3 bucket name"
  value       = aws_s3_bucket.project.bucket
}
