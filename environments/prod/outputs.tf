output "vpc_id" {
  description = "PROD VPC ID"
  value       = module.network.vpc_id
}

output "public_subnet_id" {
  description = "PROD public subnet ID"
  value       = module.network.public_subnet_id
}

output "security_group_id" {
  description = "PROD security group ID"
  value       = module.security.security_group_id
}

output "instance_id" {
  description = "PROD EC2 instance ID"
  value       = module.compute.instance_id
}

output "public_ip" {
  description = "PROD EC2 public IP"
  value       = module.compute.public_ip
}