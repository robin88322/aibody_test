#to get actual ubuntu image, can be modified or just ignored
data "aws_ami" "ubuntu" {
  most_recent = true
  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd/ubuntu-jammy-22.04-amd64-server-*"]
  }
  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }
  owners = ["099720109477"]
}

#for VPC
module "vpc" {
    source = "../../../modules/vpc"
    cidr = var.network_cidr
    public_subnet_cidr = var.public_subnet_cidr
    private_subnet_cidr = var.private_subnet_cidr
    private_az = var.default_az
    public_az = var.default_az
    env = var.environment
}

module "ec2" {
    source = "../../../modules/ec2"
    ami = data.aws_ami.ubuntu.id
    instance_type = var.instance_type
    subnet_id = module.vpc.public_subnet_id
    env = var.environment
    instance_application = "nginx"
    user_data = var.startup_script
}


# RDS, need to create one addition AZ for RDS

resource "aws_subnet" "private_additional" {
  vpc_id            = module.vpc.vpc_id
  cidr_block        = "10.2.3.0/24"
  availability_zone = "us-east-1a"

  tags = {
    Name = "${var.environment}-private-additional"
  }
}

resource "aws_route_table_association" "private" {
  subnet_id      = aws_subnet.private_additional.id
  route_table_id = module.vpc.private_route_table_id
}

module "rds_mysql" {
    source = "../../../modules/rds_mysql"
    instance_class = "db.t3.medium"
    env = var.environment
    subnets = [module.vpc.private_subnet_id, aws_subnet.private_additional.id]
}
