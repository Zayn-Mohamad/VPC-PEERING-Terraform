module "vpc_module" {
  source           = "./vpc-module"
  first_vpc_cidr   = var.first_vpc_cidr
  first_subnet_aa  = var.first_subnet_aa
  second_subnet_aa = var.second_subnet_aa
  second_vpc_cidr  = var.second_vpc_cidr
  first_subnet_bb  = var.first_subnet_bb
  second_subnet_bb = var.second_subnet_bb
}

module "ec2_module" {
  source               = "./EC2-module"
  first_vpc_id         = module.vpc_module.vpc_aa_id
  first_vpc_cidr       = var.first_vpc_cidr
  first_vpc_cidr_ipv6  = module.vpc_module.vpc_aa_ipv6_cidr_block
  second_vpc_id        = module.vpc_module.vpc_bb_id
  second_vpc_cidr      = var.second_vpc_cidr
  second_vpc_cidr_ipv6 = module.vpc_module.vpc_bb_ipv6_cidr_block
  ubuntu_ami_id        = var.ubuntu_ami_id
  my_public_ip         = var.my_public_ip
}
