variable "vpc_cidr" {
  description = "CIDR block for the VPC"
  type        = string
}

variable "cidr_public_subnet" {
  description = "List of CIDRs for public subnets"
  type        = list(string)
}

variable "cidr_private_subnet" {
  description = "List of CIDRs for private subnets"
  type        = list(string)
}

variable "availability_zones" {
  description = "List of AZs to use"
  type        = list(string)
}

variable "vpc_name" {
  description = "Name tag for the VPC"
  type        = string
}

variable "tags" {
  description = "Additional tags"
  type        = map(string)
  default     = {}
}
