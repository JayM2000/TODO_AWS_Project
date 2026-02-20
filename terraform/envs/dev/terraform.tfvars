# values for vpc module
vpc_cidr = "10.0.0.0/16"

cidr_public_subnet = [
  "10.0.1.0/24",
  "10.0.2.0/24"
]

cidr_private_subnet = [
  "10.0.11.0/24",
  "10.0.12.0/24"
]

availability_zones = [
  "ap-south-1a",
  "ap-south-1b"
]

vpc_name = "dev-vpc"

# values for ec2 module
ami_id                       = "ami-019715e0d74f695be"
instance_type                = "t3.medium"
tag_name                     = "dev-app-server"
# public_key                   = "ssh-rsa AAAAB3..."
sg_ssh_https                 = "sg-ssh12345"
ec2_sg_name                  = "react-mysql6789"

tags = {
  Project     = "myapp"
  Environment = "dev"
}
