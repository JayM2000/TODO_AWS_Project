output "instance_id" {
  description = "ID of the EC2 instance"
  value       = aws_instance.this.id
}

output "public_ip" {
  description = "Public IP of the EC2 instance"
  value       = aws_instance.this.public_ip
}

output "ssh_connection_string" {
  description = "SSH connection string for the EC2 instance"
  value       = "ssh -i <your-private-key.pem> ubuntu@${aws_instance.this.public_ip}"
}

output "sg_vpc_ssh_http_id" {
  value = aws_security_group.ec2_sg_ssh_http.id
}