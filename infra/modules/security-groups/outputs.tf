output "vpclink_sg_id" {
  value = aws_security_group.this["vpclink"].id
}

output "backend_sg_id" {
  value = aws_security_group.this["backend"].id
}

output "postgres_sg_id" {
  value = aws_security_group.this["postgres"].id
}

output "efs_sg_id" {
  value = aws_security_group.this["efs"].id
}
