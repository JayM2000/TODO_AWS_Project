# security group resource
resource "aws_security_group" "ec2_sg_ssh_http" {
  name        = var.ec2_sg_name
  description = "Enable the Port 22(SSH) & Port 80(http)"
  vpc_id      = var.vpc_id

  # ssh for terraform remote exec
  ingress {
    description = "Allow remote SSH from anywhere"
    cidr_blocks = ["0.0.0.0/0"]
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
  }

  # enable http
  ingress {
    description = "Allow HTTP request from anywhere"
    cidr_blocks = ["0.0.0.0/0"]
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
  }

  # enable http
  ingress {
    description = "Allow HTTP request from anywhere"
    cidr_blocks = ["0.0.0.0/0"]
    from_port   = 443
    to_port     = 443
    protocol    = "tcp"
  }

  #Outgoing request
  egress {
    description = "Allow outgoing request"
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "Security Groups to allow SSH(22) and HTTP(80)"
  }
}

# Create EC2 key pair from public key
resource "tls_private_key" "ec2" {
  algorithm = "RSA"
  rsa_bits  = 4096
}
resource "aws_key_pair" "this" {
  key_name   = var.tag_name
  public_key = tls_private_key.ec2.public_key_openssh
}
resource "local_file" "ec2_private_key" {
  content  = tls_private_key.ec2.private_key_pem
  filename = "${var.tag_name}.pem"
  file_permission = "0400"
}

# Create EC2 instance
resource "aws_instance" "this" {
  ami           = var.ami_id
  instance_type = var.instance_type

  subnet_id                   = var.subnet_id
  vpc_security_group_ids      = [aws_security_group.ec2_sg_ssh_http.id]

  key_name                    = aws_key_pair.this.key_name
  associate_public_ip_address = var.enable_public_ip_address

  user_data = var.user_data_install_apache

  tags = merge(
    var.tags,
    {
      Name = var.tag_name
    }
  )

  metadata_options {
    http_endpoint = "enabled"
    http_tokens   = "required"
  }
}

