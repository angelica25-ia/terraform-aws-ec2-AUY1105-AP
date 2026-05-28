output "instance_id" {
  description = "ID de la instancia EC2"
  value       = aws_instance.main.id
}

output "public_ip" {
  description = "IP pública de la instancia"
  value       = aws_instance.main.public_ip
}

output "private_ip" {
  description = "IP privada de la instancia"
  value       = aws_instance.main.private_ip
}

output "security_group_id" {
  description = "ID del Security Group"
  value       = aws_security_group.ec2_sg.id
}