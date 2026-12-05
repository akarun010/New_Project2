module "vpc_module" {
  source   = "./modules/vpc"
  vpc_cidr = var.vpc_cidr
}

module "security_module" {
  source = "./modules/security"
  vpc_id = module.vpc_module.vpc_id
}

module "ec2_module" {
  ami         = var.ami
  type        = var.type
  source      = "./modules/ec2"
  vpc_id      = module.vpc_module.vpc_id
  subnet_cidr = var.subnet_cidr
  security_id = module.security_module.security_id
}