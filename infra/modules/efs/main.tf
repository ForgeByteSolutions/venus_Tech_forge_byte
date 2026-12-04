locals {
  prefix = "${var.project_name}-${var.environment}"
}

resource "aws_efs_file_system" "postgres" {
  creation_token   = "${local.prefix}-pg-efs"
  encrypted        = true
  performance_mode = "generalPurpose"
  throughput_mode  = "bursting"

  lifecycle_policy {
    transition_to_ia = "AFTER_30_DAYS"
  }

  tags = {
    Name = "${local.prefix}-postgres-efs"
  }
}

resource "aws_efs_mount_target" "postgres" {
  count = length(var.subnet_ids)

  file_system_id  = aws_efs_file_system.postgres.id
  subnet_id       = var.subnet_ids[count.index]
  security_groups = [var.efs_security_group_id]
}

# Enforces UID/GID 999 ownership required by the official postgres:16 container
resource "aws_efs_access_point" "postgres" {
  file_system_id = aws_efs_file_system.postgres.id

  posix_user {
    gid = 999
    uid = 999
  }

  root_directory {
    path = "/postgres-data"

    creation_info {
      owner_gid   = 999
      owner_uid   = 999
      permissions = "0750"
    }
  }

  tags = {
    Name = "${local.prefix}-pg-ap"
  }
}
