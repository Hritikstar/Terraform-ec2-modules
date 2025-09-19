variable "aws_region" { default = "ap-south-1" }
variable "vpc_cidr" { default = "10.0.0.0/16" }
variable "vpc_name" { default = "myvpc" }

variable "public_subnet_cidr" { default = "10.0.1.0/24" }
variable "private_subnet_cidr" { default = "10.0.2.0/24" }
variable "public_az" { default = "ap-south-1a" }
variable "private_az" { default = "ap-south-1b" }

variable "ami_id" { default = "ami-0abcdef1234567890" } 
variable "instance_type" { default = "t3.micro" }
variable "key_name" { default = "myserver" }
