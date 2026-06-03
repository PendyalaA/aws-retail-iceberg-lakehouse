output "db_secret_name" {
  value = aws_secretsmanager_secret.retail_db.name
}

output "db_secret_arn" {
  value = aws_secretsmanager_secret.retail_db.arn
}