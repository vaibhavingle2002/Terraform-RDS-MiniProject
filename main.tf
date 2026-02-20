
#Security Group for RDS

resource "aws_security_group" "rds_sg" {
  name        = "rds_security_group"
  description = "Security group for RDS instance"
  vpc_id      = var.vpc_id_for_rds_instance

  ingress {
    description = "PostgreSQL access"
    from_port   = 5432
    to_port     = 5432
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "rds-security-group"
  }
}

#DB Subnet Group
resource "aws_db_subnet_group" "rds_subnet_group" {
  name        = "rds-subnet-group"
  description = "Subnet group for RDS"
  subnet_ids  = var.db_subnet_ids

  tags = {
    Name = "rds-subnet-group"
  }
}

# rds instance
resource "aws_db_instance" "rds_instance" {
  allocated_storage = var.rds_allocated_storage
  engine            = var.rds_db_engine
  engine_version    = var.rds_db_engine_version
  instance_class    = var.rds_instance_class
  db_name           = var.rds_db_name
  username          = var.rds_db_username
  password          = var.rds_db_password

  parameter_group_name   = "default.${var.rds_db_engine}${var.rds_db_engine_pggroup}"
  db_subnet_group_name   = aws_db_subnet_group.rds_subnet_group.name
  vpc_security_group_ids = [aws_security_group.rds_sg.id]

  backup_retention_period = var.rds_db_backup_retention_period
  backup_window           = var.rds_db_backup_window
  maintenance_window      = var.rds_maintenance_window

  #backup & maintenance Settings for RDS 
  skip_final_snapshot = true

  tags = {
    Name = "terraform-rds-instance"
  }

}