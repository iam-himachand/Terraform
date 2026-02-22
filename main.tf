# Creating the VPC and subnets
module "vpc" {
  source = "./modules/vpc"

  cidr    = var.cidr
  subnets = var.subnets
}

# Creating the EC2 instance
module "ec2" {
  source = "./modules/ec2"

  ami           = var.ami
  instance_type = var.instance_type
  subnet_id     = module.vpc.private_subnet_id
  vpc_id       = module.vpc.vpc_id
  target_group_arn = module.alb.target_group_arn
}

# Creating the ALB
module "alb" {
  source = "./modules/alb"

  vpc_id          = module.vpc.vpc_id
  public_sg_id    = module.ec2.public_sg_id
  public_subnet_ids = module.vpc.public_subnet_ids
}
