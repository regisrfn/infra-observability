# DynamoDB Tables for Observability Platform

# Table 1: observability-logs
# Stores raw logs from all services
resource "aws_dynamodb_table" "logs" {
  name           = "${var.project_name}-${var.environment}-logs"
  billing_mode   = "PAY_PER_REQUEST"  # On-demand (free tier: 25 GB + 2.5M ops)
  hash_key       = "PK"
  range_key      = "SK"

  attribute {
    name = "PK"
    type = "S"
  }

  attribute {
    name = "SK"
    type = "S"
  }

  attribute {
    name = "level"
    type = "S"
  }

  attribute {
    name = "status"
    type = "S"
  }

  # GSI for querying by log level
  global_secondary_index {
    name            = "level-index"
    hash_key        = "PK"
    range_key       = "level"
    projection_type = "ALL"
  }

  # GSI for querying by status
  global_secondary_index {
    name            = "status-index"
    hash_key        = "PK"
    range_key       = "status"
    projection_type = "ALL"
  }

  # TTL for automatic cleanup (7 days for cost optimization)
  ttl {
    attribute_name = "expires_at"
    enabled        = true
  }

  tags = var.tags
}

# Table 2: observability-metrics
# Stores aggregated metrics (hourly, daily)
resource "aws_dynamodb_table" "metrics" {
  name           = "${var.project_name}-${var.environment}-metrics"
  billing_mode   = "PAY_PER_REQUEST"
  hash_key       = "PK"
  range_key      = "SK"

  attribute {
    name = "PK"
    type = "S"
  }

  attribute {
    name = "SK"
    type = "S"
  }

  attribute {
    name = "period"
    type = "S"
  }

  # GSI for querying by period type
  global_secondary_index {
    name            = "period-index"
    hash_key        = "PK"
    range_key       = "period"
    projection_type = "ALL"
  }

  tags = var.tags
}

# Table 3: observability-patterns
# Stores detected anomalies and patterns
resource "aws_dynamodb_table" "patterns" {
  name           = "${var.project_name}-${var.environment}-patterns"
  billing_mode   = "PAY_PER_REQUEST"
  hash_key       = "PK"
  range_key      = "SK"

  attribute {
    name = "PK"
    type = "S"
  }

  attribute {
    name = "SK"
    type = "S"
  }

  attribute {
    name = "severity"
    type = "S"
  }

  # GSI for querying by severity
  global_secondary_index {
    name            = "severity-index"
    hash_key        = "PK"
    range_key       = "severity"
    projection_type = "ALL"
  }

  tags = var.tags
}

# Table 4: observability-services
# Stores registered services for auto-discovery
resource "aws_dynamodb_table" "services" {
  name           = "${var.project_name}-${var.environment}-services"
  billing_mode   = "PAY_PER_REQUEST"
  hash_key       = "service_name"

  attribute {
    name = "service_name"
    type = "S"
  }

  attribute {
    name = "status"
    type = "S"
  }

  # GSI for querying active services
  global_secondary_index {
    name            = "status-index"
    hash_key        = "status"
    range_key       = "service_name"
    projection_type = "ALL"
  }

  tags = var.tags
}
