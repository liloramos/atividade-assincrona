CREATE EXTENSION IF NOT EXISTS vector;

CREATE TABLE IF NOT EXISTS documents (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    content TEXT NOT NULL,
    embedding vector(1536) NOT NULL,
    source VARCHAR(120),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX IF NOT EXISTS documents_embedding_idx
    ON documents
    USING hnsw (embedding vector_cosine_ops);

COMMENT ON TABLE documents IS 'Tabela exemplo para textos e embeddings usados em consultas semanticas/RAG.';
COMMENT ON COLUMN documents.embedding IS 'Vetor de 1536 dimensoes, padrao comum em modelos de embedding.';
