resource "aws_db_subnet_group" "default" {
  name       = "prd-db-mysql-th-mrt"
  subnet_ids = var.subnet_ids

  tags = {
    Name = "prd-db-mysql-th-mrt"
  }
}

resource "aws_db_instance" "default" {
  allocated_storage     = var.allocated_storage
  max_allocated_storage = var.max_allocated_storage
  engine                = "mysql"
  engine_version        = var.engine_version
  identifier            = var.identifier
  instance_class        = var.instance_class
  db_name               = var.db_name
  username              = var.username
  password              = var.db_password
  db_subnet_group_name  = aws_db_subnet_group.default.name
  skip_final_snapshot   = true

  tags = {
    Name = "th-mrt-mysql-db"
  }
}
