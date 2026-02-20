# vpc module variables
variable "vpc_cidr" {
  type = string
}

variable "cidr_public_subnet" {
  type = list(string)
}

variable "cidr_private_subnet" {
  type = list(string)
}

variable "availability_zones" {
  type = list(string)
}

variable "vpc_name" {
  type = string
}

# ec2 module variables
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

variable "sg_ssh_https" {
  description = "Security group ID allowing SSH and HTTPS"
  type        = string
}

variable "ec2_sg_name" {
  description = "Security group ID for backend API access"
  type        = string
}

variable "enable_public_ip_address" {
  description = "Whether to associate a public IP"
  type        = bool
  default     = true
}


variable "tags" {
  description = "Additional tags to apply to resources"
  type        = map(string)
  default     = {}
}
