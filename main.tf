locals {
  name_prefix = "${var.project_name}-${var.environment}"
}

module "network" {
  source = "./modules/network"

  project_name         = var.project_name
  environment          = var.environment
  name_prefix          = local.name_prefix
  vpc_cidr             = var.vpc_cidr
  availability_zones   = var.availability_zones
  public_subnet_cidrs  = var.public_subnet_cidrs
  private_subnet_cidrs = var.private_subnet_cidrs
}

module "compute" {
  source = "./modules/compute"

  project_name  = var.project_name
  environment   = var.environment
  name_prefix   = local.name_prefix
  vpc_id        = module.network.vpc_id
  subnet_id     = module.network.private_subnet_ids[0]
  alb_sg_id     = module.network.alb_sg_id
  instance_type = var.instance_type
  app_port      = var.app_port
}
