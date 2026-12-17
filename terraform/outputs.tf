output "vpc_id" {
  description = "ID of the created VPC"
  value       = aws_vpc.main.id
}

output "security_group_id" {
  description = "ID of the app security group"
  value       = aws_security_group.app_sg.id
}
