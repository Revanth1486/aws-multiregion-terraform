output "vpc_id" {
  description = "ID of the VPC"
  value       = aws_vpc.this.id
}

output "web_subnet_id" {
  description = "Web subnet (public) ID"
  value       = aws_subnet.web.id
}

output "app_subnet_id" {
  description = "App subnet (private) ID"
  value       = aws_subnet.app.id
}

output "db_subnet_id" {
  description = "DB subnet (private) ID"
  value       = aws_subnet.db.id
}
