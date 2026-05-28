# Banco Vetorizado para IA com PostgreSQL e pgvector

Repositorio plug and play para subir um banco PostgreSQL com suporte a embeddings de IA usando Docker Compose e a extensao `pgvector`.

Ele atende ao cenario de RAG (Retrieval-Augmented Generation): textos podem ser transformados em vetores, gravados no banco e recuperados por similaridade semantica.

## Tecnologias

- PostgreSQL 16
- pgvector
- Docker
- Docker Compose

## Como subir a infraestrutura

Execute na raiz do repositorio:

```bash
docker-compose up -d
```

O container criado se chama `ia-vector-db`.

## Como verificar o pgvector

Aguarde alguns segundos apos subir o container e execute:

```bash
docker exec ia-vector-db psql -U admin -d vector_db -c "\dx"
```

A extensao `vector` deve aparecer na lista.

Para verificar a tabela exemplo:

```bash
docker exec ia-vector-db psql -U admin -d vector_db -c "\d documents"
```

## Como conectar no banco

```bash
docker exec -it ia-vector-db psql -U admin -d vector_db
```

Dados de conexao:

- Host: `localhost`
- Porta: `5432`
- Usuario: `admin`
- Senha: `senha123`
- Banco: `vector_db`

## Como destruir a infraestrutura

Para parar e remover o container:

```bash
docker-compose down
```

Para remover tambem o volume de dados:

```bash
docker-compose down -v
```

Use `docker-compose down -v` quando quiser recriar o banco do zero e executar o `init.sql` novamente.

## Estrutura do projeto

```text
.
|-- docker-compose.yml
|-- init.sql
`-- README.md
```

## O que cada arquivo faz

`docker-compose.yml` define o servico PostgreSQL usando a imagem `pgvector/pgvector:pg16`, expoe a porta `5432`, configura credenciais padrao, persiste os dados em volume e mapeia o `init.sql` para inicializacao automatica.

`init.sql` cria a extensao `vector`, uma tabela exemplo chamada `documents` com coluna `embedding vector(1536)` e um indice para busca por similaridade de cosseno.

`README.md` documenta o objetivo do repositorio, comandos de uso, credenciais e solucoes para problemas comuns.

## Troubleshooting rapido

| Erro | Causa provavel | Solucao |
| --- | --- | --- |
| Porta 5432 ja esta em uso | PostgreSQL local ou outro container usando a porta | Troque `5432:5432` por `5433:5432` no `docker-compose.yml` |
| Extensao `vector` nao encontrada | Imagem incorreta, como `postgres:latest` | Use `pgvector/pgvector:pg16` |
| `init.sql` nao executou | O volume ja existia de uma execucao anterior | Rode `docker-compose down -v` e depois `docker-compose up -d` |
| Banco recusa conexao | PostgreSQL ainda esta inicializando | Aguarde alguns segundos e tente novamente |

## Checklist da entrega

- [x] `docker-compose.yml` usa `pgvector/pgvector:pg16`
- [x] Porta `5432:5432` configurada
- [x] Variaveis `POSTGRES_USER`, `POSTGRES_PASSWORD` e `POSTGRES_DB` configuradas
- [x] Volume persistente em `/var/lib/postgresql/data`
- [x] `init.sql` mapeado em `/docker-entrypoint-initdb.d/`
- [x] `init.sql` cria `CREATE EXTENSION IF NOT EXISTS vector;`
- [x] Tabela exemplo com coluna `vector(1536)`
- [x] README com comandos `docker-compose up -d` e `docker-compose down -v`
