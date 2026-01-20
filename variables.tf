variable "aws_region" {
  description = "AWS region"
  type        = string
}

variable "vpc_cidr" {
  description = "VPC CIDR block"
  type        = string
}

variable "project_name" {
  description = "Project name for tagging"
  type        = string
}

variable "test_mysql_password" {
  description = "The password for the RDS database"
  type        = string
  sensitive   = true
}

variable "test_mysql_allocated_storage" {
  description = "The allocated storage in gigabytes for Test MySQL"
  type        = number
}

variable "test_mysql_max_allocated_storage" {
  description = "The upper limit to which Amazon RDS can automatically scale the storage of the DB instance for Test MySQL"
  type        = number
}

variable "test_mysql_instance_class" {
  description = "The instance type of the RDS instance for Test MySQL"
  type        = string
}

variable "test_mysql_db_name" {
  description = "The name of the database to create when the DB instance is created for Test MySQL"
  type        = string
}

variable "test_mysql_username" {
  description = "Username for the master DB user for Test MySQL"
  type        = string
}

variable "test_mysql_engine_version" {
  description = "The engine version to use for Test MySQL"
  type        = string
}

variable "test_mysql_identifier" {
  description = "The identifier for the Test MySQL RDS instance"
  type        = string
}
