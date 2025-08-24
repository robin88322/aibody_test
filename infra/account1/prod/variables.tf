variable "environment" {
  default = "prod"
}

variable "instance_type" {
  default = "t2.medium"
}

variable "network_cidr" {
  default = "10.2.0.0/16"
}

variable "public_subnet_cidr" {
  default = "10.2.1.0/24"
}

variable "private_subnet_cidr" {
  default = "10.2.2.0/24"
}

variable "default_az" {
  default = "us-east-1b"
}

variable "startup_script" {
  default = <<-EOT
            #!/bin/bash
            apt-get update -y
            apt-get install -y nginx
            systemctl start nginx
        EOT
}
