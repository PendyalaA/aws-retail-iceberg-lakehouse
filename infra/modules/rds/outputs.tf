output "db_endpoint" {
  value = aws_db_instance.retail_postgres.address
}

output "db_port" {
  value = aws_db_instance.retail_postgres.port
}

output "db_name" {
  value = aws_db_instance.retail_postgres.db_name
}

output "db_username" {
  value = aws_db_instance.retail_postgres.username
}

output "db_password" {
  value     = random_password.db_password.result
  sensitive = true
}

output "jdbc_url" {
  value = "jdbc:postgresql://${aws_db_instance.retail_postgres.address}:${aws_db_instance.retail_postgres.port}/${aws_db_instance.retail_postgres.db_name}"
}