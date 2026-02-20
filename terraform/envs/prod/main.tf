module "vpc" {
  source = "../../modules/vpc"
  vpc_cidr = var.vpc_cidr
}

module "eks" {
  source = "../../modules/eks"
  vpc_id = module.vpc.vpc_id
}
