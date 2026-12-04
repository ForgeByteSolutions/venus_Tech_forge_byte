output "default_vpc_id" {
  description = "Read-only Default VPC ID used"
  value       = module.vpc_lookup.vpc_id
}

output "default_subnet_ids" {
  description = "Dynamically discovered Default VPC subnet IDs"
  value       = module.vpc_lookup.subnet_ids
}

output "ecr_repository_urls" {
  description = "ECR repository URLs for docker push"
  value       = module.ecr.repository_urls
}

output "efs_file_system_id" {
  description = "EFS filesystem ID storing PostgreSQL data"
  value       = module.efs.file_system_id
}

output "ecs_cluster_name" {
  description = "ECS Fargate cluster name"
  value       = module.ecs.cluster_name
}

output "cloud_map_namespace" {
  description = "Cloud Map private DNS namespace"
  value       = module.cloud_map.namespace_name
}

output "api_gateway_endpoint" {
  description = "Public HTTPS Invoke URL for the backend API Gateway"
  value       = module.api_gateway.api_endpoint
}
