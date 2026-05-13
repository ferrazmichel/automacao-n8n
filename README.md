# 🤖 Projeto n8n — Automação com IA no Setor de Dados

Projeto prático para aprender **n8n** com foco em **IA aplicada a dados**, simulando cenários reais de empresas.

---

## O que é o n8n?

O **n8n** (pronuncia-se "n-eight-n") é uma plataforma de **automação de workflows** open-source e extensível. Pense nele como um "Lego de integrações": você conecta blocos (chamados **nodes**) visualmente para criar fluxos de trabalho automatizados.

### Conceitos fundamentais

| Conceito | Descrição |
|----------|-----------|
| **Workflow** | Um fluxo de automação composto por nodes conectados |
| **Node** | Um bloco que executa uma ação (ex: ler API, consultar banco, chamar IA) |
| **Trigger** | Node especial que **inicia** o workflow (ex: cron, webhook, evento) |
| **Credential** | Credenciais salvas para autenticação em serviços externos |
| **Execution** | Uma execução individual de um workflow |
| **Expression** | Fórmulas dinâmicas usando `{{ }}` para acessar dados entre nodes |
| **Pin Data** | Fixar dados de teste num node para iterar rapidamente |

### Como funciona na prática

```
[Trigger] → [Node A: Buscar dados] → [Node B: Transformar] → [Node C: Enviar resultado]
```

Cada node recebe dados do anterior, processa, e passa adiante. Os dados fluem como **arrays de objetos JSON**.

---

## O que o n8n é capaz de fazer?

### 🔗 Integrações (400+ nodes nativos)
- **Bancos de dados**: PostgreSQL, MySQL, MongoDB, Redis, Supabase
- **APIs/SaaS**: Google Sheets, Slack, HubSpot, Salesforce, Notion, Airtable
- **Cloud**: AWS (S3, Lambda, SQS), GCP, Azure
- **AI/LLM**: OpenAI, Anthropic, Google Gemini, Hugging Face, Ollama (local)
- **Dados**: HTTP Request (qualquer API), FTP, CSV, XML, Excel

### 🧠 Capacidades de IA (AI Agent nodes)
- **AI Agent**: Cria agentes que raciocinam e usam ferramentas
- **AI Chain**: Sequências de prompts com contexto
- **Vector Store**: Integração com Pinecone, Qdrant, Supabase Vector
- **Embeddings**: Geração de embeddings para busca semântica
- **Memory**: Memória de conversação para chatbots
- **Text Classifier**: Classificação automática de texto
- **Sentiment Analysis**: Análise de sentimento
- **Summarizer**: Resumo automático de documentos

### ⚙️ Funcionalidades-chave
- **Code Node**: Escrever JavaScript/Python customizado
- **IF/Switch**: Lógica condicional
- **Loop/SplitInBatches**: Processamento em lote
- **Error Trigger**: Tratamento de erros
- **Sub-workflows**: Modularização (um workflow chama outro)
- **Webhook**: Expor endpoints HTTP
- **Schedule**: Agendamento (cron)

---

## Casos de uso mais comuns nas empresas

### 1. 📊 ETL e Pipelines de Dados
> **O mais relevante para a vaga**
- Extrair dados de APIs/planilhas → Transformar → Carregar no data warehouse
- Sincronizar dados entre sistemas (CRM ↔ banco ↔ planilha)
- Consolidar métricas de múltiplas fontes

### 2. 🤖 Automação com IA
- Classificar tickets de suporte com LLM
- Analisar sentimento de reviews/feedbacks
- Gerar resumos automáticos de reuniões/documentos
- RAG (Retrieval-Augmented Generation) com base de conhecimento

### 3. 📈 Monitoramento e Alertas
- Monitorar KPIs e disparar alertas no Slack/Teams
- Detectar anomalias em métricas e notificar equipe
- Relatórios automáticos diários/semanais

### 4. 🔄 Sincronização de Sistemas
- Novo lead no CRM → Criar registro no banco + notificar vendas
- Atualizar inventário entre e-commerce e ERP
- Webhook de pagamento → Atualizar status + enviar nota

### 5. 📝 Processamento de Documentos
- OCR em documentos → Extrair dados → Salvar no banco
- Processar CSVs recebidos por email
- Validar e enriquecer dados de cadastro

---

## Estrutura do projeto

```
automacao_n8n/
├── docker-compose.yml          # Infraestrutura (n8n + Postgres + Redis)
├── init-db/
│   └── 01-schema.sql           # Schema e dados de exemplo
├── workflows/
│   ├── 01-etl-basico.json              # ETL: API → Transformação → Banco
│   ├── 02-classificacao-ia.json        # Classificação de texto com AI
│   ├── 03-pipeline-dados-agendado.json # Pipeline agendado com error handling
│   ├── 04-webhook-processamento.json   # Webhook que recebe e processa dados
│   └── 05-agente-ia-dados.json         # AI Agent para consultar dados
├── shared/                     # Arquivos compartilhados com o container
├── exercicios/
│   └── EXERCICIOS.md           # Exercícios práticos para treinar
├── GUIA_ESTUDO.md              # Guia de estudo para a entrevista
└── README.md                   # Este arquivo
```

---

## Como rodar

### Pré-requisitos
- [Docker](https://docs.docker.com/get-docker/) e Docker Compose instalados

### Subindo o ambiente

```bash
cd automacao_n8n
docker-compose up -d
```

### Acessando o n8n

Abra o navegador em: **http://localhost:5678**

- **Usuário**: `admin`
- **Senha**: `admin123`

### Importando os workflows

1. No n8n, clique no menu **☰** → **Import from File**
2. Selecione os arquivos `.json` da pasta `workflows/`
3. Os workflows serão importados prontos para uso

### Parando o ambiente

```bash
docker-compose down          # Para os containers
docker-compose down -v       # Para E remove os dados (reset completo)
```

---

## Configurando credenciais no n8n

Antes de rodar os workflows, configure as credenciais:

### PostgreSQL (obrigatório)
1. Vá em **Settings** → **Credentials** → **Add Credential**
2. Selecione **Postgres**
3. Configure:
   - Host: `postgres` (nome do container)
   - Port: `5432`
   - Database: `n8n_data`
   - User: `n8n`
   - Password: `n8n_password`

### OpenAI (para workflows de IA)
1. Adicione uma credential do tipo **OpenAI API**
2. Insira sua API Key (obtenha em https://platform.openai.com/api-keys)
3. Workflows de IA usam `gpt-4o-mini` por padrão (mais barato)

> **Dica**: Se não quiser gastar com API, os workflows de IA podem ser adaptados para usar **Ollama** (IA local e gratuita).

---

## Próximos passos

1. ✅ Suba o ambiente com `docker-compose up -d`
2. ✅ Acesse http://localhost:5678 e explore a interface
3. ✅ Importe e execute os workflows na ordem (01 → 05)
4. ✅ Faça os exercícios em `exercicios/EXERCICIOS.md`
5. ✅ Leia o `GUIA_ESTUDO.md` para se preparar para a entrevista
