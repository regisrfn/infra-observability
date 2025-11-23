# DynamoDB Tables Outputs
output "logs_table_name" {
  description = "Nome da tabela de logs"
  value       = module.dynamodb.logs_table_name
}

output "logs_table_arn" {
  description = "ARN da tabela de logs"
  value       = module.dynamodb.logs_table_arn
}

output "metrics_table_name" {
  description = "Nome da tabela de métricas"
  value       = module.dynamodb.metrics_table_name
}

output "metrics_table_arn" {
  description = "ARN da tabela de métricas"
  value       = module.dynamodb.metrics_table_arn
}

output "patterns_table_name" {
  description = "Nome da tabela de patterns"
  value       = module.dynamodb.patterns_table_name
}

output "patterns_table_arn" {
  description = "ARN da tabela de patterns"
  value       = module.dynamodb.patterns_table_arn
}
