resource "aws_kms_key" "lakehouse" {
  description             = "${var.project_name}-${var.environment}-lakehouse-key"
  deletion_window_in_days = 7
  enable_key_rotation     = true

  tags = {
    Project     = var.project_name
    Environment = var.environment
  }
}

resource "aws_kms_alias" "lakehouse" {
  name          = "alias/${var.project_name}-${var.environment}"
  target_key_id = aws_kms_key.lakehouse.key_id
}