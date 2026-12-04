output "postgres_log_group_name" {
  value = aws_cloudwatch_log_group.postgres.name
}

output "backend_log_group_name" {
  value = aws_cloudwatch_log_group.backend.name
}

output "api_gateway_log_group_arn" {
  value = aws_cloudwatch_log_group.api_gateway.arn
}
