# Guia de Estudo — n8n para Entrevista (IA + Dados)

Tópicos que provavelmente vão aparecer na entrevista, organizados por prioridade.

---

## 🔴 Prioridade Alta — Domine estes tópicos

### 1. Conceitos fundamentais do n8n

**Perguntas prováveis:**
- "O que é o n8n e como ele se diferencia de outras ferramentas?"
- "Quais são os principais conceitos do n8n?"

**Respostas-chave:**
- n8n é uma plataforma de automação **open-source**, **self-hosted** e **fair-code**
- Diferencial vs Zapier/Make: **código aberto**, **self-hosted** (dados sob seu controle), **Code node** para customização total, **sem limite de execuções**
- Conceitos: Workflow, Node, Trigger, Credential, Expression, Execution
- Dados fluem como **arrays de objetos JSON** entre nodes
- Suporta **branching** (IF/Switch), **looping** (SplitInBatches), **error handling**

### 2. n8n para pipelines de dados (ETL)

**Perguntas prováveis:**
- "Como você usaria o n8n para criar um pipeline de dados?"
- "Quais nodes são mais úteis para trabalhar com dados?"

**Pontos para mencionar:**
- **Extract**: HTTP Request, Postgres/MySQL, Google Sheets, Spreadsheet File
- **Transform**: Code node (JS/Python), Set, Merge, SplitInBatches, Item Lists
- **Load**: Postgres, Redis, HTTP Request (para APIs de destino)
- **Patterns**: Agendamento com Schedule Trigger, error handling com Error Trigger
- **Limitações**: n8n não substitui Airflow/dbt para pipelines pesados. É ideal para **orquestração leve**, integrações e automações que conectam sistemas

### 3. n8n + IA (LLMs, classificação, agentes)

**Perguntas prováveis:**
- "Como integrar IA no n8n?"
- "Quais casos de uso de IA você implementaria?"

**Pontos para mencionar:**
- Nodes nativos: **OpenAI**, **AI Agent**, **AI Chain**, **Vector Store**
- Casos de uso:
  - **Classificação de texto** (tickets, feedbacks, reviews)
  - **NLP-to-SQL** (perguntas em linguagem natural → consulta ao banco)
  - **Resumo automático** de documentos/emails
  - **RAG** (Retrieval-Augmented Generation) com Vector Store
  - **Chatbots** com memória de conversação
- Prompt engineering importa: temperatura baixa para tarefas determinísticas, instruções claras no system prompt
- **Segurança**: sanitizar outputs da IA antes de usar (ex: SQL injection via IA)

### 4. Expressions e referências entre nodes

**Saiba usar:**
```javascript
// Acessar dados do node anterior
{{ $json.campo }}

// Acessar dados de um node específico
{{ $node['Nome do Node'].json.campo }}

// Acessar todos os itens
{{ $input.all() }}

// Acessar item atual no loop
{{ $input.item.json.campo }}

// Funções úteis
{{ $now.toISO() }}
{{ $json.valor ? 'sim' : 'nao' }}
{{ $json.lista.length }}
```

---

## 🟡 Prioridade Média — Bom saber

### 5. Error handling e observabilidade

- **Error Trigger**: workflow separado que captura erros de outros workflows
- **Try/Catch**: no Code node, usar try/catch para erros esperados
- **Execution History**: toda execução fica logada com inputs/outputs
- **Retry**: configurável por workflow (retry on failure)
- **Boas práticas**: logar execuções em tabela própria, monitorar com alertas

### 6. Webhooks e integrações

- n8n expõe webhooks como endpoints HTTP (GET/POST/PUT/DELETE)
- Útil para: receber eventos de outros sistemas, criar APIs simples
- **Respond to Webhook**: controlar exatamente a resposta HTTP
- **Autenticação**: pode configurar basic auth, header auth nos webhooks

### 7. Escalabilidade e deployment

- **Self-hosted**: Docker, Docker Compose, Kubernetes
- **n8n Cloud**: versão SaaS gerenciada
- **Queue mode**: para alta escala, usa Redis + workers separados
- **Variáveis de ambiente**: configuração via env vars
- **Backup**: exportar workflows como JSON, versionamento em Git

### 8. Code node — JavaScript e Python

```javascript
// JavaScript no Code node
const items = $input.all();

// Transformar dados
return items.map(item => ({
  json: {
    campo_novo: item.json.campo_existente.toUpperCase(),
    calculado: item.json.valor * 1.1
  }
}));

// IMPORTANTE: sempre retornar array de { json: {...} }
```

---

## 🟢 Prioridade Baixa — Diferencial

### 9. Sub-workflows e modularização

- Um workflow pode chamar outro (como uma função)
- Útil para: reusar lógica, organizar fluxos complexos
- Node: **Execute Workflow**

### 10. Community nodes

- n8n tem um ecossistema de nodes da comunidade
- Pode criar seus próprios nodes customizados
- Publicar no npm para a comunidade usar

### 11. Comparação com outras ferramentas

| Ferramenta | Tipo | Preço | Self-hosted | Code | IA nativa |
|------------|------|-------|-------------|------|-----------|
| **n8n** | Automação | Free/Paid | ✅ | ✅ JS/Python | ✅ |
| Zapier | Automação | Pago | ❌ | ❌ | Parcial |
| Make (Integromat) | Automação | Pago | ❌ | Limitado | Parcial |
| Airflow | Orquestração | Free | ✅ | ✅ Python | ❌ |
| Prefect | Orquestração | Free/Paid | ✅ | ✅ Python | ❌ |

**Quando n8n vs Airflow?**
- n8n: integrações visuais, webhooks, automações de negócio, prototipagem rápida com IA
- Airflow: pipelines de dados pesados, DAGs complexas, ecossistema data engineering

---

## Perguntas para você fazer na entrevista

Demonstrar interesse e maturidade técnica:

1. "Vocês usam n8n self-hosted ou cloud? Qual a infra por trás?"
2. "Quantos workflows ativos vocês têm hoje? Qual o mais crítico?"
3. "Como vocês fazem versionamento dos workflows? Git?"
4. "Os workflows de IA usam qual modelo/provider? Têm preocupação com custo de tokens?"
5. "Qual o maior desafio hoje na automação de dados de vocês?"
6. "Vocês usam n8n como orquestrador principal ou ele complementa outro tool (Airflow, dbt)?"

---

## Checklist pré-entrevista

- [ ] Subi o ambiente com Docker e executei os 5 workflows
- [ ] Criei pelo menos 2 workflows do zero (sem importar)
- [ ] Sei explicar o fluxo de dados entre nodes
- [ ] Sei usar expressions `{{ }}` com confiança
- [ ] Conheço Code node (JS ou Python)
- [ ] Entendo como webhooks funcionam no n8n
- [ ] Sei explicar como integrar IA (OpenAI/LLM) no n8n
- [ ] Fiz o exercício 4.1 (projeto integrado)
- [ ] Sei as diferenças entre n8n, Zapier, Airflow
- [ ] Preparei perguntas para fazer ao entrevistador
