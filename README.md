# 🗄️ Observability Infrastructure

Infraestrutura compartilhada para a plataforma de observabilidade.

## 📦 Recursos Criados

### DynamoDB Tables (On-Demand)

| Tabela | Descrição | Chaves | GSIs |
|--------|-----------|--------|------|
| **observability-logs** | Logs brutos de todos os services | PK: `SERVICE#{service_name}`<br>SK: `LOG#{timestamp}` | level-index<br>status-index |
| **observability-metrics** | Métricas agregadas (hourly, daily) | PK: `SERVICE#{service_name}`<br>SK: `METRIC#{period}#{timestamp}` | period-index |
| **observability-patterns** | Anomalias e padrões detectados | PK: `SERVICE#{service_name}`<br>SK: `PATTERN#{timestamp}` | severity-index |

### Free Tier AWS (Permanente)
- ✅ 25 GB storage
- ✅ 2.5M reads/mês
- ✅ 2.5M writes/mês

**Custo estimado: $0/mês** (até ~10k logs/dia)

---

## 🚀 Deploy

### Pré-requisitos
- Terraform >= 1.13.5
- AWS CLI configurado
- Conta AWS

### Passos

```bash
# 1. Navegar para o diretório
cd infra-observability

# 2. Revisar variáveis (opcional)
vim terraform/terraform.tfvars

# 3. Deploy
./deploy-infra.sh
```

### Outputs

Após o deploy, os nomes das tabelas serão salvos em `DYNAMODB_TABLES.txt`:

```
LOGS_TABLE_NAME=observability-dev-logs
METRICS_TABLE_NAME=observability-dev-metrics
PATTERNS_TABLE_NAME=observability-dev-patterns
```

---

## 📊 Estrutura das Tabelas

### 1. observability-logs

Armazena logs brutos de todos os services.

**Chave Primária:**
```
PK: SERVICE#weather-forecast-api
SK: LOG#2025-11-22T14:30:00.123Z
```

**Atributos:**
```json
{
  "PK": "SERVICE#weather-forecast-api",
  "SK": "LOG#2025-11-22T14:30:00.123Z",
  "service_name": "weather-forecast-api",
  "trace_id": "abc123-def456",
  "level": "INFO",
  "duration_ms": 245,
  "status": "success",
  "endpoint": "/api/weather/city/3543204",
  "error_type": null,
  "metadata": {
    "city_id": "3543204",
    "cache_hit": true
  },
  "ttl": 1735000000
}
```

**Queries:**
- Logs de um service em time range
- Logs por level (ERROR, WARN, INFO)
- Logs por status (success, error)

---

### 2. observability-metrics

Armazena métricas agregadas calculadas pelo backend.

**Chave Primária:**
```
PK: SERVICE#weather-forecast-api
SK: METRIC#HOURLY#2025-11-22T14
```

**Atributos:**
```json
{
  "PK": "SERVICE#weather-forecast-api",
  "SK": "METRIC#HOURLY#2025-11-22T14",
  "period": "hourly",
  "timestamp": "2025-11-22T14:00:00Z",
  "request_count": 145,
  "avg_duration_ms": 230,
  "p50_duration_ms": 210,
  "p95_duration_ms": 450,
  "p99_duration_ms": 680,
  "error_count": 3,
  "error_rate": 0.021,
  "cache_hit_rate": 0.85
}
```

**Queries:**
- Métricas horárias do dia
- Métricas diárias do mês
- Comparação de períodos

---

### 3. observability-patterns

Armazena anomalias detectadas pelo sistema.

**Chave Primária:**
```
PK: SERVICE#weather-forecast-api
SK: PATTERN#2025-11-22T14:30:00Z
```

**Atributos:**
```json
{
  "PK": "SERVICE#weather-forecast-api",
  "SK": "PATTERN#2025-11-22T14:30:00Z",
  "severity": "warning",
  "pattern_type": "high_error_rate",
  "description": "Error rate spiked to 12% (threshold: 5%)",
  "metric_value": 0.12,
  "threshold": 0.05,
  "detected_at": "2025-11-22T14:30:00Z"
}
```

**Queries:**
- Anomalias por severity
- Histórico de patterns de um service

---

## 🔧 Configuração

### Variáveis (terraform.tfvars)

```hcl
# Região AWS
aws_region = "sa-east-1"

# Projeto
project_name = "observability"
environment  = "dev"
```

### Ambientes

Para criar múltiplos ambientes (dev, staging, prod):

```bash
# Dev
terraform workspace new dev
terraform apply -var="environment=dev"

# Prod
terraform workspace new prod
terraform apply -var="environment=prod"
```

---

## 📝 Integração com Backend

O backend (`bkd-observability`) precisa dos nomes das tabelas.

**Copiar para bkd-observability:**

```bash
# Após deploy, copiar outputs
cp DYNAMODB_TABLES.txt ../bkd-observability/.env
```

**No backend, usar:**

```python
import os

LOGS_TABLE_NAME = os.environ.get('LOGS_TABLE_NAME')
METRICS_TABLE_NAME = os.environ.get('METRICS_TABLE_NAME')
PATTERNS_TABLE_NAME = os.environ.get('PATTERNS_TABLE_NAME')
```

---

## 🗑️ Destroy

Para remover todos os recursos:

```bash
cd terraform
terraform destroy
```

⚠️ **Atenção:** Isso vai deletar todas as tabelas e seus dados!

---

## 💰 Custos

### Free Tier (Permanente)
- Storage: 25 GB
- Reads: 2.5M/mês
- Writes: 2.5M/mês

### Após Free Tier
- Storage: $0.25/GB/mês
- Reads: $0.25/1M
- Writes: $1.25/1M

**Estimativa:**
- 100 logs/dia: **$0/mês** ✅
- 10k logs/dia: **$0/mês** ✅
- 100k logs/dia: **$5-8/mês**

---

## 📚 Próximos Passos

1. ✅ Deploy da infraestrutura concluído
2. → Deploy do backend (`bkd-observability`)
3. → Deploy do frontend (`app-observability`)
4. → Configurar CloudWatch Logs Subscription Filter

---

## 🤝 Contribuindo

Estrutura de módulos Terraform seguindo best practices:
- Módulos reutilizáveis
- Outputs bem documentados
- Variables com defaults sensatos
- Tags consistentes
