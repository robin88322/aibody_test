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

module "iam_role" {
    source = "../../../modules/iam_role"
}

module "ec2" {
    source = "../../../modules/ec2"
    ami = data.aws_ami.ubuntu.id
    instance_type = var.instance_type
    subnet_id = module.vpc.public_subnet_id
    env = var.environment
    instance_application = "docker"
    user_data = var.startup_script
    iam_instance_profile = module.iam_role.s3_instance_profile
}
