output "instance_public_ip" {
  description = "Public IP of the EC2 instance"
  value       = aws_instance.todo.public_ip
}

output "instance_id" {
  description = "ID of the EC2 instance"
  value       = aws_instance.todo.id
}

output "private_key_path" {
  description = "Path to the private key file"
  value       = local_file.todo_private_key.filename
}

output "security_group_id" {
  description = "ID of the security group"
  value       = aws_security_group.todo_sg.id
}
