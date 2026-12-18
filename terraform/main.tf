module "network" {
  source = "./modules/network"

  project          = var.project
  environment      = var.environment
  vpc_cidr         = var.vpc_cidr
  azs              = var.azs
  alb_ingress_cidr = var.alb_ingress_cidr
}