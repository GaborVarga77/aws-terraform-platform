resource "aws_kms_key" "state" {
  description             = "Encrypts Terraform state for ${var.project_name}"
  enable_key_rotation     = true
  rotation_period_in_days = 365
  deletion_window_in_days = 7

  lifecycle {
    prevent_destroy = true
  }
}

resource "aws_kms_alias" "state" {
  name          = "alias/${var.project_name}-tfstate"
  target_key_id = aws_kms_key.state.key_id
}
