resource "aws_cloudwatch_log_group" "postgres" {
  name              = "/ecs/${var.project_name}/${var.environment}/postgres"
  retention_in_days = var.retention_in_days
}

resource "aws_cloudwatch_log_group" "backend" {
  name              = "/ecs/${var.project_name}/${var.environment}/backend"
  retention_in_days = var.retention_in_days
}

resource "aws_cloudwatch_log_group" "api_gateway" {
  name              = "/aws/apigateway/${var.project_name}-${var.environment}"
  retention_in_days = var.retention_in_days
}
