output "vpc_id" {
  description = "ID of the created VPC"
  value       = aws_vpc.main.id
}

output "security_group_id" {
  description = "ID of the app security group"
  value       = aws_security_group.app_sg.id
}

output "public_subnet_id" {
  description = "ID of the public web-tier subnet"
  value       = aws_subnet.public.id
}

output "private_app_subnet_id" {
  description = "ID of the private app-tier subnet"
  value       = aws_subnet.private_app.id
}

output "private_db_subnet_id" {
  description = "ID of the private db-tier subnet"
  value       = aws_subnet.private_db.id
}

output "ec2_public_ip" {
  description = "Public IP address of the FastAPI EC2 instance"
  value       = aws_instance.app_server.public_ip
}

output "app_url" {
  description = "Public URL for the FastAPI application"
  value       = "http://${aws_instance.app_server.public_ip}:8000"
}
