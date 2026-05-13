# Exercícios Práticos — n8n para IA e Dados

Exercícios organizados por nível. Faça na ordem para construir conhecimento progressivo.

---

## 🟢 Nível 1 — Básico (Familiarização)

### Exercício 1.1: Seu primeiro workflow manual
1. Crie um novo workflow no n8n
2. Adicione um node **Manual Trigger**
3. Adicione um node **Set** que cria um campo `mensagem` com valor "Olá, n8n!"
4. Execute manualmente e observe os dados na saída

**O que aprender**: como a interface funciona, como dados fluem entre nodes.

### Exercício 1.2: Buscar dados de uma API
1. Use o **HTTP Request** node para buscar `https://api.github.com/users/octocat`
2. Adicione um **Set** node para extrair apenas: `login`, `name`, `public_repos`, `followers`
3. Execute e confira os dados

**O que aprender**: HTTP Request node, expressões `{{ $json.campo }}`.

### Exercício 1.3: Lógica condicional
1. Use o **HTTP Request** para buscar `https://jsonplaceholder.typicode.com/todos`
2. Adicione um **IF** node: se `completed` for `true`, vá por um caminho; se `false`, outro
3. Em cada caminho, adicione um **Set** que marca o status como "concluído" ou "pendente"

**O que aprender**: IF node, ramificação de fluxo.

---

## 🟡 Nível 2 — Intermediário (Dados)

### Exercício 2.1: ETL com banco de dados
1. Modifique o workflow `01-etl-basico` para:
   - Buscar dados de `https://jsonplaceholder.typicode.com/posts`
   - Contar o número de posts por `userId`
   - Salvar o resultado na tabela `metricas_diarias` do Postgres

**O que aprender**: agregação de dados no Code node, inserção no banco.

### Exercício 2.2: Processamento em lote
1. Crie um workflow que:
   - Leia todos os registros da tabela `clientes` no Postgres
   - Use **SplitInBatches** para processar 3 de cada vez
   - Para cada lote, adicione um campo `classificacao` baseado no `score_engajamento`:
     - `>= 0.8` → "VIP"
     - `>= 0.5` → "Ativo"
     - `< 0.5` → "Em risco"

**O que aprender**: SplitInBatches, loop patterns no n8n.

### Exercício 2.3: Webhook com validação
1. Crie um webhook POST em `/api/novo-cliente`
2. Valide os campos obrigatórios: `nome`, `email`
3. Se válido → insira no Postgres e responda 201
4. Se inválido → responda 400 com mensagem de erro

**O que aprender**: Webhook, validação, Respond to Webhook node.

---

## 🟠 Nível 3 — Avançado (IA + Dados)

### Exercício 3.1: Classificador de feedback com IA
1. Crie um webhook que recebe uma lista de feedbacks de clientes
2. Para cada feedback, use a OpenAI para classificar:
   - Sentimento (positivo/negativo/neutro)
   - Urgência (alta/média/baixa)
   - Departamento responsável (suporte/produto/vendas)
3. Salve tudo na tabela `analise_sentimento`
4. Retorne um resumo agregado

**O que aprender**: Integração com LLM, prompt engineering no n8n.

### Exercício 3.2: Pipeline de dados agendado com alerta
1. Crie um pipeline que roda todo dia às 9h:
   - Consulte clientes com `ultima_compra` há mais de 90 dias
   - Gere um relatório em formato tabela (usando Code node)
   - Se houver mais de 3 clientes inativos, simule envio de alerta
2. Adicione error handling com o Error Trigger

**O que aprender**: Schedule Trigger, cron, error handling, lógica de negócio.

### Exercício 3.3: NLP-to-SQL (desafio)
1. Modifique o workflow `05-agente-ia-dados` para:
   - Aceitar perguntas sobre a tabela `metricas_diarias` além de `clientes`
   - Atualizar o prompt do sistema com o schema de ambas as tabelas
   - Adicionar cache: se a mesma pergunta for feita, retornar resultado salvo
   - Usar Redis para o cache

**O que aprender**: Prompt engineering avançado, Redis, design de AI agents.

---

## 🔴 Nível 4 — Projeto integrado (para impressionar na entrevista)

### Exercício 4.1: Dashboard de dados automatizado
Crie um sistema completo que:

1. **Ingestão** (Workflow A):
   - Webhook recebe dados de vendas (JSON)
   - Valida, normaliza e salva no Postgres

2. **Processamento** (Workflow B - agendado):
   - Todo dia, calcula métricas: total vendas, ticket médio, top produtos
   - Identifica anomalias (vendas 2x acima/abaixo da média)
   - Salva métricas consolidadas

3. **Análise com IA** (Workflow C):
   - Webhook recebe pergunta em linguagem natural
   - IA gera SQL, executa, e retorna resposta formatada
   - Salva o log de perguntas/respostas

4. **Alertas** (Workflow D):
   - Monitora tabela de métricas
   - Se detectar anomalia, gera análise com IA e simula envio de alerta

**O que aprender**: Arquitetura de workflows, sub-workflows, design de sistemas com n8n.

---

## Dicas para os exercícios

- **Pin Data**: Use para fixar dados de teste e iterar sem executar tudo
- **Execute Step**: Clique em "Test step" para executar um node individual
- **Expression Editor**: Use `{{ }}` e explore o editor de expressões
- **Console.log**: No Code node, use `console.log()` para debug (aparece nos logs)
- **Execution History**: Veja execuções anteriores para entender o fluxo de dados
