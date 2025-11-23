#!/bin/bash
# Script de Deploy da Infraestrutura (DynamoDB)
# Usage: ./deploy-infra.sh

set -e

# Cores
GREEN='\033[0;32m'
BLUE='\033[0;34m'
RED='\033[0;31m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

echo -e "${BLUE}============================================${NC}"
echo -e "${BLUE}  Deploy Observability Infrastructure${NC}"
echo -e "${BLUE}============================================${NC}"
echo ""

# Ir para o diretório terraform
cd "$(dirname "$0")/terraform"

# ============================================
# FASE 1: Validações
# ============================================
echo -e "${YELLOW}🔍 FASE 1: Validações${NC}"
echo "========================"

if [ ! -f "terraform.tfvars" ]; then
    echo -e "${RED}❌ Erro: terraform.tfvars não encontrado!${NC}"
    exit 1
fi
echo -e "${GREEN}✓${NC} terraform.tfvars encontrado"

# ============================================
# FASE 2: Terraform Init
# ============================================
echo -e "\n${YELLOW}🔧 FASE 2: Terraform Init${NC}"
echo "============================"

terraform init -upgrade
echo -e "${GREEN}✓${NC} Terraform inicializado"

# ============================================
# FASE 3: Terraform Validate
# ============================================
echo -e "\n${YELLOW}✅ FASE 3: Terraform Validate${NC}"
echo "================================"

terraform validate
echo -e "${GREEN}✓${NC} Configuração validada"

# ============================================
# FASE 4: Terraform Plan
# ============================================
echo -e "\n${YELLOW}📋 FASE 4: Terraform Plan${NC}"
echo "==========================="

terraform plan -out=tfplan
echo -e "${GREEN}✓${NC} Plano criado (tfplan)"

# ============================================
# FASE 5: Terraform Apply
# ============================================
echo -e "\n${YELLOW}🚀 FASE 5: Terraform Apply${NC}"
echo "============================"

terraform apply tfplan
echo -e "${GREEN}✓${NC} Infraestrutura criada"

# ============================================
# FASE 6: Outputs
# ============================================
echo -e "\n${YELLOW}📤 FASE 6: Outputs${NC}"
echo "==================="

echo ""
echo -e "${BLUE}DynamoDB Tables:${NC}"
echo -e "  Logs:     $(terraform output -raw logs_table_name)"
echo -e "  Metrics:  $(terraform output -raw metrics_table_name)"
echo -e "  Patterns: $(terraform output -raw patterns_table_name)"

# Salvar outputs em arquivo
cat > ../DYNAMODB_TABLES.txt << EOF
LOGS_TABLE_NAME=$(terraform output -raw logs_table_name)
METRICS_TABLE_NAME=$(terraform output -raw metrics_table_name)
PATTERNS_TABLE_NAME=$(terraform output -raw patterns_table_name)
EOF

echo ""
echo -e "${GREEN}✓${NC} Outputs salvos em DYNAMODB_TABLES.txt"

# ============================================
# Resumo Final
# ============================================
echo ""
echo -e "${GREEN}============================================${NC}"
echo -e "${GREEN}  ✅ Deploy Concluído!${NC}"
echo -e "${GREEN}============================================${NC}"
echo ""
echo -e "${BLUE}💡 Próximos passos:${NC}"
echo -e "   1. Copie os nomes das tabelas para bkd-observability"
echo -e "   2. Configure as variáveis de ambiente no backend"
echo -e "   3. Execute o deploy do backend"
echo ""
