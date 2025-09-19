variable "ami_id" { type = string }
variable "instance_type" { type = string }
variable "subnet_id" { type = string }
variable "security_group_ids" { type = list(string) }
variable "key_name" { type = string }
variable "generate_key" { type = bool }
variable "associate_public_ip" { type = bool }
variable "tags" { type = map(string) }
