#!/bin/bash
# Script para testar os workflows que usam webhooks

echo "=== Testando Workflow 02: Classificação de Texto ==="
echo ""
curl -s -X POST http://localhost:5678/webhook/classificar-texto \
  -H "Content-Type: application/json" \
  -d '{
    "texto": "Adorei o produto! Entrega rápida e qualidade excelente. Recomendo para todos."
  }' | python3 -m json.tool

echo ""
echo "=== Testando Workflow 04: Processamento em Lote ==="
echo ""
curl -s -X POST http://localhost:5678/webhook/processar-lote \
  -H "Content-Type: application/json" \
  -d '{
    "registros": [
      {"nome": "Ana", "email": "ANA@test.com", "valor": 1500, "categoria": "premium"},
      {"nome": "Bruno", "email": "bruno@test.com", "valor": 200, "categoria": "regular"},
      {"nome": "Carla", "email": "invalido", "valor": 50, "categoria": "basico"},
      {"nome": "Diego", "email": "diego@empresa.com", "valor": 3000, "categoria": "premium"},
      {"nome": "Eva", "email": "eva@test.com", "valor": 750, "categoria": "regular"},
      {"nome": "Fabio", "email": "fabio@test.com", "valor": 100, "categoria": "basico"},
      {"nome": "Gabi", "email": "gabi@empresa.com", "valor": 5000, "categoria": "premium"}
    ]
  }' | python3 -m json.tool

echo ""
echo "=== Testando Workflow 05: AI Agent (NLP-to-SQL) ==="
echo ""
curl -s -X POST http://localhost:5678/webhook/perguntar-dados \
  -H "Content-Type: application/json" \
  -d '{
    "pergunta": "Quais são os clientes premium com maior total de compras?"
  }' | python3 -m json.tool
