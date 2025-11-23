# Logs Table Outputs
output "logs_table_name" {
  description = "Nome da tabela de logs"
  value       = aws_dynamodb_table.logs.name
}

output "logs_table_arn" {
  description = "ARN da tabela de logs"
  value       = aws_dynamodb_table.logs.arn
}

# Metrics Table Outputs
output "metrics_table_name" {
  description = "Nome da tabela de métricas"
  value       = aws_dynamodb_table.metrics.name
}

output "metrics_table_arn" {
  description = "ARN da tabela de métricas"
  value       = aws_dynamodb_table.metrics.arn
}

# Patterns Table Outputs
output "patterns_table_name" {
  description = "Nome da tabela de patterns"
  value       = aws_dynamodb_table.patterns.name
}

output "patterns_table_arn" {
  description = "ARN da tabela de patterns"
  value       = aws_dynamodb_table.patterns.arn
}

# Services Table Outputs
output "services_table_name" {
  description = "Nome da tabela de services"
  value       = aws_dynamodb_table.services.name
}

output "services_table_arn" {
  description = "ARN da tabela de services"
  value       = aws_dynamodb_table.services.arn
}
