output "namespace_id" {
  value = aws_service_discovery_private_dns_namespace.this.id
}

output "namespace_name" {
  value = aws_service_discovery_private_dns_namespace.this.name
}

output "postgres_service_arn" {
  value = aws_service_discovery_service.postgres.arn
}

output "backend_service_arn" {
  value = aws_service_discovery_service.backend.arn
}
