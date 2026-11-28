# Esquema Relacional do Banco de Dados – SUPLEFITVERSE

Este documento apresenta a conversão do Diagrama Entidade-Relacionamento (DER) para o modelo relacional normalizado em Terceira Forma Normal (3FN), detalhando as entidades, atributos, chaves primárias (PK) e chaves estrangeiras (FK).

## 1. Estrutura das Tabelas

### `clientes`
Armazena os dados cadastrais dos clientes da plataforma.
- **id** (PK) – `SERIAL`
- **nome** – `VARCHAR(150)` (NOT NULL)
- **email** – `VARCHAR(150)` (UNIQUE, NOT NULL)
- **criado_em** – `TIMESTAMP` (DEFAULT NOW())

---

### `pedidos`
Registra os pedidos realizados pelos clientes.
- **id** (PK) – `SERIAL`
- **cliente_id** (FK → `clientes.id`) – `INTEGER` (NOT NULL)
- **valor_total** – `NUMERIC(10,2)` (NOT NULL, CHECK >= 0)
- **status** – `VARCHAR(50)` (NOT NULL, DEFAULT 'Simulacao')
- **criado_em** – `TIMESTAMP` (DEFAULT NOW())

---

### `produtos`
Contém o catálogo de suplementos disponíveis na loja.
- **id** (PK) – `INTEGER`
- **nome** – `VARCHAR(200)` (NOT NULL)
- **category** – `VARCHAR(50)` (NOT NULL)
- **price** – `NUMERIC(10,2)` (NOT NULL, CHECK >= 0)
- **image** – `TEXT`
- **descricao** – `TEXT`

---

### `itens_pedido`
Tabela associativa que resolve o relacionamento N:N entre `pedidos` e `produtos`.
- **id** (PK) – `SERIAL`
- **pedido_id** (FK → `pedidos.id`) – `INTEGER` (NOT NULL)
- **produto_id** (FK → `produtos.id`) – `INTEGER` (NOT NULL)
- **quantidade** – `INTEGER` (NOT NULL, CHECK > 0)

---

### `contatos`
Gerencia as mensagens enviadas pelo formulário de atendimento ("Fale Conosco").
- **id** (PK) – `SERIAL`
- **nome** – `VARCHAR(150)` (NOT NULL)
- **email** – `VARCHAR(150)` (NOT NULL)
- **assunto** – `VARCHAR(150)` (DEFAULT 'Geral')
- **mensagem** – `TEXT` (NOT NULL)
- **criado_em** – `TIMESTAMP` (DEFAULT NOW())

---

## 2. Resumo Notacional

- `clientes (id PK, nome, email, criado_em)`
- `pedidos (id PK, cliente_id FK → clientes, valor_total, status, criado_em)`
- `produtos (id PK, nome, category, price, image, descricao)`
- `itens_pedido (id PK, pedido_id FK → pedidos, produto_id FK → produtos, quantidade)`
- `contatos (id PK, nome, email, assunto, mensagem, criado_em)`