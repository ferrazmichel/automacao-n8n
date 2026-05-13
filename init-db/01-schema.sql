-- Tabela para simular dados de clientes (usada nos workflows)
CREATE TABLE IF NOT EXISTS clientes (
    id SERIAL PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL,
    segmento VARCHAR(50),
    score_engajamento DECIMAL(3,2),
    ultima_compra DATE,
    total_compras DECIMAL(10,2),
    criado_em TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Tabela para logs de processamento de dados
CREATE TABLE IF NOT EXISTS pipeline_logs (
    id SERIAL PRIMARY KEY,
    workflow_name VARCHAR(100),
    status VARCHAR(20),
    registros_processados INTEGER,
    erros INTEGER DEFAULT 0,
    detalhes JSONB,
    executado_em TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Tabela para resultados de análise de sentimento
CREATE TABLE IF NOT EXISTS analise_sentimento (
    id SERIAL PRIMARY KEY,
    texto_original TEXT,
    sentimento VARCHAR(20),
    score DECIMAL(3,2),
    categorias TEXT[],
    modelo_usado VARCHAR(50),
    processado_em TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Tabela para métricas consolidadas
CREATE TABLE IF NOT EXISTS metricas_diarias (
    id SERIAL PRIMARY KEY,
    data DATE NOT NULL,
    metrica VARCHAR(100) NOT NULL,
    valor DECIMAL(15,4),
    dimensao VARCHAR(100),
    fonte VARCHAR(50),
    criado_em TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Dados de exemplo para clientes
INSERT INTO clientes (nome, email, segmento, score_engajamento, ultima_compra, total_compras) VALUES
('Ana Silva', 'ana.silva@email.com', 'premium', 0.92, '2026-05-01', 15000.00),
('Carlos Souza', 'carlos.souza@email.com', 'regular', 0.45, '2026-03-15', 3200.00),
('Maria Santos', 'maria.santos@email.com', 'premium', 0.88, '2026-04-28', 22000.00),
('Pedro Lima', 'pedro.lima@email.com', 'basico', 0.22, '2025-12-10', 800.00),
('Juliana Costa', 'juliana.costa@email.com', 'regular', 0.67, '2026-04-10', 5600.00),
('Ricardo Alves', 'ricardo.alves@email.com', 'premium', 0.95, '2026-05-10', 45000.00),
('Fernanda Rocha', 'fernanda.rocha@email.com', 'basico', 0.15, '2025-08-20', 400.00),
('Bruno Martins', 'bruno.martins@email.com', 'regular', 0.55, '2026-02-28', 4100.00);
