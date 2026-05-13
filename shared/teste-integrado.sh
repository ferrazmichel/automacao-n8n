#!/bin/bash
# ============================================
# TESTE INTEGRADO - Todos os Workflows n8n
# ============================================

BASE_URL="http://localhost:5678/webhook"
VERDE='\033[0;32m'
VERMELHO='\033[0;31m'
AZUL='\033[0;34m'
AMARELO='\033[1;33m'
NC='\033[0m'

echo ""
echo "=========================================="
echo "  TESTE INTEGRADO - Projeto n8n"
echo "=========================================="
echo ""

# ------------------------------------------
# WORKFLOW 01 - ETL Básico (trigger manual)
# ------------------------------------------
echo -e "${AZUL}[1/5] Workflow 01 - ETL Básico${NC}"
echo "  → Este workflow usa trigger manual."
echo "  → Execute manualmente no n8n clicando 'Execute Workflow'."
echo ""

# ------------------------------------------
# WORKFLOW 02 - Classificação com IA
# ------------------------------------------
echo -e "${AZUL}[2/5] Workflow 02 - Classificação de Texto com IA${NC}"
echo "  → Enviando texto negativo..."
RESULT_02=$(curl -s -w "\n%{http_code}" -X POST "$BASE_URL/classificar-texto" \
  -H "Content-Type: application/json" \
  -d '{"texto": "Produto horrível, veio quebrado e o suporte não resolveu. Nunca mais compro aqui."}')
HTTP_CODE=$(echo "$RESULT_02" | tail -1)
BODY=$(echo "$RESULT_02" | head -n -1)
if [ "$HTTP_CODE" = "200" ]; then
  echo -e "  ${VERDE}✓ HTTP $HTTP_CODE - Sucesso${NC}"
  echo "  Resposta: $BODY" | head -c 200
else
  echo -e "  ${VERMELHO}✗ HTTP $HTTP_CODE${NC}"
  echo "  $BODY" | head -c 200
fi
echo ""
echo ""

# ------------------------------------------
# WORKFLOW 03 - Pipeline Agendado (cron)
# ------------------------------------------
echo -e "${AZUL}[3/5] Workflow 03 - Pipeline de Dados Agendado${NC}"
echo "  → Este workflow é disparado por cron (8h da manhã)."
echo "  → Execute manualmente no n8n clicando 'Execute Workflow'."
echo ""

# ------------------------------------------
# WORKFLOW 04 - Processamento em Lote
# ------------------------------------------
echo -e "${AZUL}[4/5] Workflow 04 - Webhook Processamento em Lote${NC}"
echo "  → Enviando lote com 6 registros (2 inválidos)..."
RESULT_04=$(curl -s -w "\n%{http_code}" -X POST "$BASE_URL/processar-lote" \
  -H "Content-Type: application/json" \
  -d '{
    "registros": [
      {"nome": "Ana Silva", "email": "ana@empresa.com", "valor": 1500.00, "categoria": "vendas"},
      {"nome": "Bruno Costa", "email": "bruno@empresa.com", "valor": 850.75, "categoria": "marketing"},
      {"nome": "", "email": "invalido", "valor": 200, "categoria": "teste"},
      {"nome": "Carla Lima", "email": "carla@empresa.com", "valor": 3200.50, "categoria": "vendas"},
      {"nome": "Diego Souza", "email": "diego@empresa.com", "valor": -50, "categoria": "suporte"},
      {"nome": "Elena Rocha", "email": "elena@empresa.com", "valor": 420.00, "categoria": "vendas"}
    ]
  }')
HTTP_CODE=$(echo "$RESULT_04" | tail -1)
BODY=$(echo "$RESULT_04" | head -n -1)
if [ "$HTTP_CODE" = "200" ]; then
  echo -e "  ${VERDE}✓ HTTP $HTTP_CODE - Sucesso${NC}"
  echo "  Resposta: $BODY" | head -c 300
else
  echo -e "  ${VERMELHO}✗ HTTP $HTTP_CODE${NC}"
  echo "  $BODY" | head -c 200
fi
echo ""
echo ""

# ------------------------------------------
# WORKFLOW 05 - NLP-to-SQL (AI Agent)
# ------------------------------------------
echo -e "${AZUL}[5/5] Workflow 05 - AI Agent: NLP-to-SQL${NC}"

PERGUNTAS=(
  "Quantos clientes existem por segmento?"
  "Qual o cliente com maior score de engajamento?"
  "Qual o total de compras dos clientes premium?"
)

for i in "${!PERGUNTAS[@]}"; do
  PERGUNTA="${PERGUNTAS[$i]}"
  echo "  → Pergunta $((i+1)): $PERGUNTA"
  RESULT_05=$(curl -s -w "\n%{http_code}" -X POST "$BASE_URL/perguntar-dados" \
    -H "Content-Type: application/json" \
    -d "{\"pergunta\": \"$PERGUNTA\"}")
  HTTP_CODE=$(echo "$RESULT_05" | tail -1)
  BODY=$(echo "$RESULT_05" | head -n -1)
  if [ "$HTTP_CODE" = "200" ]; then
    echo -e "  ${VERDE}✓ HTTP $HTTP_CODE${NC}"
    echo "  Resposta: $BODY" | head -c 300
  else
    echo -e "  ${VERMELHO}✗ HTTP $HTTP_CODE${NC}"
    echo "  $BODY" | head -c 200
  fi
  echo ""
  sleep 2
done

echo ""
echo "=========================================="
echo -e "  ${VERDE}TESTE INTEGRADO FINALIZADO${NC}"
echo "=========================================="
echo ""
echo "Verifique os resultados detalhados no n8n:"
echo "  → http://localhost:5678"
echo "  → Menu lateral: Executions (histórico)"
echo ""
