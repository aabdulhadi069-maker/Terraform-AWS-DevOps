variable "aws_region" {
  description = "AWS region for all resources"
  type        = string
  default     = "us-east-1"
}

variable "project_name" {
  description = "Short lowercase project identifier"
  type        = string
  default     = "abdulhadi-devops"
}

variable "ec2_instance_type" {
  type    = string
  default = "t2.micro"
}

variable "rds_instance_class" {
  type    = string
  default = "db.t3.micro"
}

variable "db_name" {
  type    = string
  default = "devopsdb"
}

variable "db_username" {
  type    = string
  default = "dbadmin"
}

variable "db_password" {
  description = "Set through TF_VAR_db_password or an untracked tfvars file"
  type        = string
  sensitive   = true
}

variable "ssh_allowed_cidr" {
  description = "Your public IP in CIDR notation, for example 203.0.113.10/32"
  type        = string
}
