module "network" {
  source = "./modules/network"

  project          = var.project
  environment      = var.environment
  vpc_cidr         = var.vpc_cidr
  azs              = var.azs
  alb_ingress_cidr = var.alb_ingress_cidr
}

module "data" {
  source = "./modules/data"

  project     = var.project
  environment = var.environment

  private_data_subnet_ids = module.network.private_data_subnet_ids
  rds_sg_id               = module.network.rds_sg_id

  master_username = var.master_username
  master_password = var.master_password
  app_username    = var.app_username
}

module "secrets" {
  source = "./modules/secrets"

  project     = var.project
  environment = var.environment
}