output "public_instance_id" {
  value = module.public_ec2.instance_id
}

output "private_instance_id" {
  value = module.private_ec2.instance_id
}

output "public_instance_ip" {
  value = module.public_ec2.public_ip
}

output "private_instance_private_ip" {
  value = module.private_ec2.private_ip
}

output "public_instance_private_key" {
  value     = module.public_ec2.private_key_pem
  sensitive = true
}

output "private_instance_private_key" {
  value     = module.private_ec2.private_key_pem
  sensitive = true
}
