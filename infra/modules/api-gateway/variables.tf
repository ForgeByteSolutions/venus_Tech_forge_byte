variable "project_name" {
  type = string
}

variable "environment" {
  type = string
}

variable "subnet_ids" {
  type = list(string)
}

variable "vpclink_security_group_id" {
  type = string
}

variable "backend_cloud_map_arn" {
  type = string
}

variable "access_log_group_arn" {
  type = string
}

variable "cors_allow_origins" {
  type    = list(string)
  default = ["*"]
}
