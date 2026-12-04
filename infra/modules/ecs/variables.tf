variable "aws_region" {
  type = string
}

variable "project_name" {
  type = string
}

variable "environment" {
  type = string
}

variable "namespace_name" {
  type = string
}

variable "subnet_ids" {
  type = list(string)
}

variable "postgres_security_group_id" {
  type = string
}

variable "backend_security_group_id" {
  type = string
}

variable "execution_role_arn" {
  type = string
}

variable "task_role_arn" {
  type = string
}

variable "efs_file_system_id" {
  type = string
}

variable "efs_access_point_id" {
  type = string
}

variable "postgres_log_group_name" {
  type = string
}

variable "backend_log_group_name" {
  type = string
}

variable "postgres_cloud_map_arn" {
  type = string
}

variable "backend_cloud_map_arn" {
  type = string
}

variable "postgres_image_uri" {
  type = string
}

variable "backend_image_uri" {
  type = string
}

variable "postgres_desired_count" {
  type = number
}

variable "backend_desired_count" {
  type = number
}

variable "postgres_cpu" {
  type = number
}

variable "postgres_memory" {
  type = number
}

variable "backend_cpu" {
  type = number
}

variable "backend_memory" {
  type = number
}

variable "postgres_user" {
  type = string
}

variable "postgres_password" {
  type      = string
  sensitive = true
}

variable "postgres_db" {
  type = string
}

variable "jwt_secret" {
  type      = string
  sensitive = true
}

variable "jwt_refresh_secret" {
  type      = string
  sensitive = true
}

variable "jwt_expires_in" {
  type    = string
  default = "1h"
}

variable "jwt_refresh_expires_in" {
  type    = string
  default = "7d"
}

variable "frontend_url" {
  type = string
}
