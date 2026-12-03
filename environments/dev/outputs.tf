
output "vpc_id" {
  description = "DEV VPC ID"
  value       = module.network.vpc_id
}

output "public_subnet_id" {
  description = "DEV public subnet ID"
  value       = module.network.public_subnet_id
}

output "security_group_id" {
  description = "DEV security group ID"
  value       = module.security.security_group_id
}

output "ec2_instance_id" {
  description = "DEV EC2 instance ID"
  value       = module.compute.instance_id
}

output "ec2_public_ip" {
  description = "DEV EC2 public IP"
  value       = module.compute.public_ip
}
