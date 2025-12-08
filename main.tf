module "vpc" {
  source     = "./modules/vpc"
  cidr_block = "10.0.0.0/16"
  vpc_name   = "terraform-demo-vpc-${terraform.workspace}"
}

module "ec2" {
  source         = "./modules/ec2"
  instance_name  = "demo-ec2-${terraform.workspace}"
  instance_type  = "t2.micro"
  subnet_id      = module.vpc.default_subnet_id
  instance_count = 2
}


resource "aws_security_group" "sg" {
  for_each    = {
    ssh  = 22
    http = 80
    https = 443
  }

  name        = "allow-${each.key}"
  description = "Allow port ${each.value}"
  vpc_id      = module.vpc.vpc_id

  ingress {
    from_port   = each.value
    to_port     = each.value
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }
}
