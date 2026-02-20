module "vpc" {
  source = "../../modules/vpc"

  vpc_cidr           = var.vpc_cidr
  cidr_public_subnet  = var.cidr_public_subnet
  cidr_private_subnet = var.cidr_private_subnet
  availability_zones = var.availability_zones
  vpc_name           = var.vpc_name
  tags               = var.tags
}

module "app_ec2" {
  source = "../../modules/ec2"

  ami_id                        = var.ami_id
  instance_type                = var.instance_type
  tag_name                     = var.tag_name
  subnet_id                   = tolist(module.vpc.public_subnet_ids)[0]
  ec2_sg_name                 = var.ec2_sg_name
  enable_public_ip_address     = var.enable_public_ip_address
  user_data_install_apache     = templatefile("../../templates/ec2_install_apache.sh", {})
  tags                         = var.tags
  vpc_id                      = module.vpc.vpc_id
}
