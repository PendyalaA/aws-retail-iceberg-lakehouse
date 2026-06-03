resource "aws_secretsmanager_secret" "retail_db" {
  name = "${var.project_name}/${var.environment}/rds/postgres"

  tags = {
    Name        = "${var.project_name}-${var.environment}-rds-secret"
    Project     = var.project_name
    Environment = var.environment
  }
}

resource "aws_secretsmanager_secret_version" "retail_db" {
  secret_id = aws_secretsmanager_secret.retail_db.id

  secret_string = jsonencode({
    username = var.db_username
    password = var.db_password
    host     = var.db_endpoint
    port     = var.db_port
    dbname   = var.db_name
    jdbc_url = var.jdbc_url
  })
}