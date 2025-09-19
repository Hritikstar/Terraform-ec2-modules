terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "6.13.0"
    }
  }
}

provider "aws" {
  region = var.aws_region
}

module "vpc" {
  source = "./modules/vpc"
  cidr   = var.vpc_cidr
  name   = var.vpc_name
}

module "subnets" {
  source       = "./modules/subnets"
  vpc_id       = module.vpc.vpc_id
  public_cidr  = var.public_subnet_cidr
  private_cidr = var.private_subnet_cidr
  public_az    = var.public_az
  private_az   = var.private_az
}

module "networking" {
  source            = "./modules/networking"
  vpc_id            = module.vpc.vpc_id
  public_subnet_id  = module.subnets.public_subnet_id
  private_subnet_id = module.subnets.private_subnet_id
}

module "security_groups" {
  source = "./modules/security_groups"
  vpc_id = module.vpc.vpc_id
}

module "public_ec2" {
  source             = "./modules/ec2"
  ami_id             = var.ami_id
  instance_type      = var.instance_type
  subnet_id          = module.subnets.public_subnet_id
  security_group_ids = [module.security_groups.public_sg_id]
  key_name           = var.key_name
  generate_key       = true
  associate_public_ip = true
  tags               = { Name = "PublicInstance" }
}

module "private_ec2" {
  source             = "./modules/ec2"
  ami_id             = var.ami_id
  instance_type      = var.instance_type
  subnet_id          = module.subnets.private_subnet_id
  security_group_ids = [module.security_groups.private_sg_id]
  key_name           = var.key_name
  generate_key       = true
  associate_public_ip = false
  tags               = { Name = "PrivateInstance" }
}
