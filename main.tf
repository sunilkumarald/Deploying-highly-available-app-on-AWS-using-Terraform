module "vpc" {
  source              = "./modules/vpc"
  project_name        = var.project_name
  vpc_cidr           = var.vpc_cidr
  public_subnet_cidrs = var.public_subnet_cidrs
}

module "alb" {
  source             = "./modules/alb"
  project_name       = var.project_name
  vpc_id             = module.vpc.vpc_id
  public_subnet_ids  = module.vpc.public_subnet_ids  # Matches the variable name in alb module
  health_check_path  = var.alb_health_check_path
  depends_on         = [module.vpc]
}

module "asg" {
  source            = "./modules/asg"
  project_name      = var.project_name
  vpc_id            = module.vpc.vpc_id
  public_subnet_ids = module.vpc.public_subnet_ids  # Matches the variable name in asg module
  alb_sg_id         = module.alb.alb_sg_id         # Make sure this output exists in alb module
  target_group_arn  = module.alb.target_group_arn  # Make sure this output exists in alb module
  instance_type     = var.instance_type
  min_size          = var.min_size
  max_size          = var.max_size
  desired_capacity  = var.desired_capacity
  ssh_key_name      = var.ssh_key_name
  depends_on        = [module.alb]
}
