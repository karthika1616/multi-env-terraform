
variable "ami_id" {
  description = "Ubuntu AMI ID for Mumbai region"
  type        = string
}

variable "allowed_ssh_cidr" {
  description = "Your public IP address with /32"
  type        = string
}
