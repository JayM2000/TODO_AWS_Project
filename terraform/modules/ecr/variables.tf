variable "ami_id" {
  description = "AMI ID for the EC2 instance"
  type        = string
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
}

variable "tag_name" {
  description = "Name tag for the EC2 instance"
  type        = string
}

# variable "public_key" {
#   description = "SSH public key for EC2 key pair"
#   type        = string
# }

variable "subnet_id" {
  description = "Subnet ID where EC2 will be launched"
  type        = string
}

# variable "sg_enable_ssh_https" {
#   description = "Security group ID allowing SSH and HTTPS"
#   type        = string
# }

variable "enable_public_ip_address" {
  description = "Whether to associate a public IP"
  type        = bool
}

variable "user_data_install_apache" {
  description = "User data script to run on instance startup"
  type        = string
}

variable "tags" {
  description = "Additional tags to apply to resources"
  type        = map(string)
  default     = {}
}

variable "ec2_sg_name" {
  type = string
  description = "security group name"
}

variable "vpc_id" {
  type = string
  description = "vpc id for security group"
}