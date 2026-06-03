output "vpc_id" {
  value = aws_vpc.main.id
}

output "public_subnet_id" {
  value = aws_subnet.public.id
}

output "private_subnet_ids" {
  value = [
    aws_subnet.private_1.id,
    aws_subnet.private_2.id
  ]
}

output "rds_security_group_id" {
  value = aws_security_group.rds.id
}

output "glue_security_group_id" {
  value = aws_security_group.glue.id
}

output "private_route_table_id" {
  value = aws_route_table.private.id
}