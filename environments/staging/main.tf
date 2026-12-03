
provider "aws" {
  region = "ap-south-1"
}

module "network" {
  source = "../../modules/network"

  environment        = "staging"
  vpc_cidr           = "10.20.0.0/16"
  public_subnet_cidr = "10.20.1.0/24"
  availability_zone  = "ap-south-1a"
}

module "security" {
  source = "../../modules/security"

  environment      = "staging"
  vpc_id           = module.network.vpc_id
  allowed_ssh_cidr = var.allowed_ssh_cidr
}

module "compute" {
  source = "../../modules/compute"

  environment       = "staging"
  ami_id            = var.ami_id
  instance_type     = "t3.micro"
  subnet_id         = module.network.public_subnet_id
  security_group_id = module.security.security_group_id
}
