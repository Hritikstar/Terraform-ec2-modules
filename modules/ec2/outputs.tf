output "instance_id" {
  value = aws_instance.this.id
}

output "public_ip" {
  value = aws_instance.this.public_ip
}

output "private_ip" {
  value = aws_instance.this.private_ip
}

output "private_key_pem" {
  value     = var.generate_key ? tls_private_key.mykey[0].private_key_pem : ""
  sensitive = true
}
