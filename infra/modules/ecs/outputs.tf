output "cluster_name" {
  value = aws_ecs_cluster.this.name
}

output "cluster_arn" {
  value = aws_ecs_cluster.this.arn
}

output "postgres_service_name" {
  value = aws_ecs_service.postgres.name
}

output "backend_service_name" {
  value = aws_ecs_service.backend.name
}
