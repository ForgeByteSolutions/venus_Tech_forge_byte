module "vpc_lookup" {
  source = "./modules/vpc-lookup"
}

module "security_groups" {
  source = "./modules/security-groups"

  project_name = var.project_name
  environment  = var.environment
  vpc_id       = module.vpc_lookup.vpc_id
}

module "ecr" {
  source = "./modules/ecr"

  repositories = [
    "${var.project_name}-postgres",
    "${var.project_name}-backend",
  ]
  force_delete = var.ecr_force_delete
}

module "iam" {
  source = "./modules/iam"

  project_name = var.project_name
  environment  = var.environment
}

module "cloudwatch" {
  source = "./modules/cloudwatch"

  project_name      = var.project_name
  environment       = var.environment
  retention_in_days = var.log_retention_days
}

module "efs" {
  source = "./modules/efs"

  project_name          = var.project_name
  environment           = var.environment
  subnet_ids            = module.vpc_lookup.subnet_ids
  efs_security_group_id = module.security_groups.efs_sg_id
}

module "cloud_map" {
  source = "./modules/cloud-map"

  namespace_name = var.namespace_name
  vpc_id         = module.vpc_lookup.vpc_id
}

module "ecs" {
  source = "./modules/ecs"

  aws_region                 = var.aws_region
  project_name               = var.project_name
  environment                = var.environment
  namespace_name             = var.namespace_name
  subnet_ids                 = module.vpc_lookup.subnet_ids
  postgres_security_group_id = module.security_groups.postgres_sg_id
  backend_security_group_id  = module.security_groups.backend_sg_id
  execution_role_arn         = module.iam.ecs_task_execution_role_arn
  task_role_arn              = module.iam.ecs_task_role_arn
  efs_file_system_id         = module.efs.file_system_id
  efs_access_point_id        = module.efs.postgres_access_point_id
  postgres_log_group_name    = module.cloudwatch.postgres_log_group_name
  backend_log_group_name     = module.cloudwatch.backend_log_group_name
  postgres_cloud_map_arn     = module.cloud_map.postgres_service_arn
  backend_cloud_map_arn      = module.cloud_map.backend_service_arn
  postgres_image_uri         = "${module.ecr.repository_urls["${var.project_name}-postgres"]}:${var.image_tag}"
  backend_image_uri          = "${module.ecr.repository_urls["${var.project_name}-backend"]}:${var.image_tag}"
  postgres_desired_count     = var.postgres_desired_count
  backend_desired_count      = var.backend_desired_count
  postgres_cpu               = var.postgres_cpu
  postgres_memory            = var.postgres_memory
  backend_cpu                = var.backend_cpu
  backend_memory             = var.backend_memory
  postgres_user              = var.postgres_user
  postgres_password          = var.postgres_password
  postgres_db                = var.postgres_db
  jwt_secret                 = var.jwt_secret
  jwt_refresh_secret         = var.jwt_refresh_secret
  jwt_expires_in             = var.jwt_expires_in
  jwt_refresh_expires_in     = var.jwt_refresh_expires_in
  frontend_url               = var.frontend_url

  depends_on = [
    module.efs,
    module.iam,
    module.cloudwatch,
  ]
}

module "api_gateway" {
  source = "./modules/api-gateway"

  project_name              = var.project_name
  environment               = var.environment
  subnet_ids                = module.vpc_lookup.subnet_ids
  vpclink_security_group_id = module.security_groups.vpclink_sg_id
  backend_cloud_map_arn     = module.cloud_map.backend_service_arn
  access_log_group_arn      = module.cloudwatch.api_gateway_log_group_arn
  cors_allow_origins        = [for o in split(",", var.frontend_url) : trimspace(o) if trimspace(o) != ""]
}
