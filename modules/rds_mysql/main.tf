resource "random_password" "db_password" {
  length  = 16
  special = true
}

resource "aws_db_subnet_group" "subnet_group" {
  name       = "${var.env}-db-subnet-group"
  subnet_ids = var.subnets

}

resource "aws_db_instance" "mysql" {
  allocated_storage   = 20
  engine              = "mysql"
  engine_version      = "8.0"
  instance_class      = var.instance_class
  db_name             = "main"
  username            = "admin"
  password            = random_password.db_password.result
  skip_final_snapshot = true
  db_subnet_group_name = aws_db_subnet_group.subnet_group.name
  multi_az            = false
}


resource "aws_secretsmanager_secret" "db" {
  name = "${var.env}-mysql-admin-password"
}

resource "aws_secretsmanager_secret_version" "db" {
  secret_id     = aws_secretsmanager_secret.db.id
  secret_string = random_password.db_password.result
}
