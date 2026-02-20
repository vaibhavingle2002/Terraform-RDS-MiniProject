variable "rds_region" {
  description = " This is Region Used for Deployment of Resources "
  type        = string
}

variable "rds_instance_class" {
  description = "Instance Type of an RDS db Instance."
  type        = string
}

variable "rds_db_name" {
  description = "Name of DB instance to be Created."
  type        = string
}

variable "rds_db_engine" {
  description = "Database Engine which we are using in Project"
  type        = string
}

variable "rds_db_engine_version" {
  description = "version of the database engine which we are using."
  type        = string
}
variable "rds_db_engine_pggroup" {
  description = "version of the parameter group"
  type        = string
}
variable "rds_db_username" {
  description = "Username for log in the RDS instance"
  type        = string
}

variable "rds_db_password" {
  description = "Password for Log in the RDS instance"
  type        = string
}

variable "rds_allocated_storage" {
  description = "Allocated storage of rds db instance in GB"
  type        = number
}
variable "vpc_id_for_rds_instance" {
  description = "ID of the VPC where the RDS instance will get deployed"
  type        = string
}

variable "db_subnet_ids" {
  description = "A list of subnet IDs within the VPC in which we are using for db instance deployment."
  type        = list(string)
}

variable "rds_db_backup_retention_period" {
  description = "The number of days to retain backups"
  type        = number
}

variable "rds_db_backup_window" {
  description = "The daily time range during which automated backups are created"
  type        = string
}

variable "rds_maintenance_window" {
  description = "The weekly time range during which system maintenance can occur"
  type        = string
}