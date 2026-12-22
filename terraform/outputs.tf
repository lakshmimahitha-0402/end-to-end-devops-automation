
output "ec2_instance_id" {
  description = "ID of the existing EC2 instance"
  value       = aws_instance.devops_server.id
}

output "ec2_instance_type" {
  description = "EC2 instance type"
  value       = aws_instance.devops_server.instance_type
}

output "ec2_private_ip" {
  description = "Private IPv4 address"
  value       = aws_instance.devops_server.private_ip
}

output "ec2_availability_zone" {
  description = "EC2 availability zone"
  value       = aws_instance.devops_server.availability_zone
}

output "ec2_instance_state" {
  description = "Current EC2 instance state"
  value       = aws_instance.devops_server.instance_state
}
