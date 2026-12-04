variable "aws_region" {
  description = "AWS region for deployment"
  type        = string
  default     = "ap-south-1"
}

variable "project_name" {
  description = "Project prefix for naming all AWS resources"
  type        = string
  default     = "venu-tech"
}

variable "environment" {
  description = "Deployment environment name (e.g., dev, staging, prod)"
  type        = string
  default     = "dev"
}

variable "namespace_name" {
  description = "AWS Cloud Map private DNS namespace"
  type        = string
  default     = "venu-dev.local"
}

variable "image_tag" {
  description = "Docker image tag pushed to ECR for postgres and backend"
  type        = string
  default     = "dev-v1"
}

variable "ecr_force_delete" {
  description = "Allow terraform destroy to remove non-empty ECR repositories"
  type        = bool
  default     = true
}

variable "log_retention_days" {
  description = "CloudWatch log retention in days"
  type        = number
  default     = 14
}

# Set both to 0 on initial apply before pushing ECR images, then set to 1 after pushing images.
variable "postgres_desired_count" {
  description = "Desired task count for Postgres ECS service (0 before ECR push, max 1 with EFS)"
  type        = number
  default     = 0

  validation {
    condition     = var.postgres_desired_count >= 0 && var.postgres_desired_count <= 1
    error_message = "postgres_desired_count must be 0 or 1 when backed by EFS to prevent multi-writer corruption."
  }
}

variable "backend_desired_count" {
  description = "Desired task count for Backend ECS service (0 before ECR push, >=1 after)"
  type        = number
  default     = 0
}

variable "postgres_cpu" {
  description = "Fargate CPU units for Postgres task"
  type        = number
  default     = 512
}

variable "postgres_memory" {
  description = "Fargate memory (MiB) for Postgres task"
  type        = number
  default     = 1024
}

variable "backend_cpu" {
  description = "Fargate CPU units for Backend task"
  type        = number
  default     = 512
}

variable "backend_memory" {
  description = "Fargate memory (MiB) for Backend task"
  type        = number
  default     = 1024
}

# Container .env values passed directly into ECS Task Definitions (no Secrets Manager)
variable "postgres_user" {
  description = "PostgreSQL username"
  type        = string
  default     = "postgres"
}

variable "postgres_password" {
  description = "PostgreSQL password (avoid '@' or '/' so DATABASE_URL stays valid)"
  type        = string
  sensitive   = true
}

variable "postgres_db" {
  description = "PostgreSQL database name"
  type        = string
  default     = "venu_tech_db"
}

variable "jwt_secret" {
  description = "JWT access token signing secret"
  type        = string
  sensitive   = true
}

variable "jwt_refresh_secret" {
  description = "JWT refresh token signing secret"
  type        = string
  sensitive   = true
}

variable "jwt_expires_in" {
  description = "JWT access token expiration"
  type        = string
  default     = "1h"
}

variable "jwt_refresh_expires_in" {
  description = "JWT refresh token expiration"
  type        = string
  default     = "7d"
}

variable "frontend_url" {
  description = "Allowed frontend origin for NestJS CORS (e.g., https://main.xxxx.amplifyapp.com or *)"
  type        = string
  default     = "*"
}
