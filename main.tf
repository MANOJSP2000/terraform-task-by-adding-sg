module "ec2_sg" {
  source = "./modules/security-group"
  name   = "ec2-sg"
  vpc_id = var.vpc_id

  ingress_rules = [
    {
      from_port = 22
      to_port   = 22
      protocol  = "tcp"
      cidr      = "0.0.0.0/0"
    }
  ]
}

module "alb_sg" {
  source = "./modules/security-group"
  name   = "alb-sg"
  vpc_id = var.vpc_id

  ingress_rules = [
    {
      from_port = 80
      to_port   = 80
      protocol  = "tcp"
      cidr      = "0.0.0.0/0"
    }
  ]
}

module "ec2" {
  source                 = "./modules/ec2"
  count                  = 1
  ami_id                 = "ami-0ecb62995f68bb549"
  availability_zone      = "us-east-1a"
  instance_type          = "t3.micro"
  key_name               = "my-key"
  security_group_id      = module.ec2_sg.sg_id
  subnet_id              = var.private_subnet_id
  associate_public_ip    = true
  iam_instance_profile   = "ec2-role"
  user_data              = file("user-data.sh")
  volume_type            = "gp3"
  volume_size            = 10
}

module "alb" {
  source            = "./modules/alb"
  vpc_id            = var.vpc_id
  subnets           = var.alb_subnets
  security_group_id = module.alb_sg.sg_id
}
