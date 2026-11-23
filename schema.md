# Esquema Relacional do Banco de Dados – SUPLEFITVERSE

Este documento apresenta a conversão do Diagrama Entidade-Relacionamento (DER) para o modelo relacional normalizado em Terceira Forma Normal (3FN), detalhando as entidades, atributos, chaves primárias (PK) e chaves estrangeiras (FK).

## 1. Estrutura das Tabelas

### `cliente`
Armazena os dados cadastrais dos clientes da plataforma.
* **id** (PK) – `SERIAL`
* **nome** – `VARCHAR` (NOT NULL)
* **email** – `VARCHAR` (UNIQUE, NOT NULL)
* **criado_em** – `TIMESTAMP` (DEFAULT CURRENT_TIMESTAMP)

---

### `pedido`
Registra os pedidos realizados pelos clientes.
* **id** (PK) – `SERIAL`
* **cliente_id** (FK → `cliente.id`) – `INTEGER` (NOT NULL)
* **valor_total** – `NUMERIC(10,2)` (NOT NULL)
* **status** – `VARCHAR` (NOT NULL)
* **criado_em** – `TIMESTAMP` (DEFAULT CURRENT_TIMESTAMP)

---

### `produto`
Contém o catálogo de suplementos disponíveis na loja.
* **id** (PK) – `SERIAL`
* **nome** – `VARCHAR` (NOT NULL)
* **category** – `VARCHAR` (NOT NULL)
* **price** – `NUMERIC(10,2)` (NOT NULL)
* **image** – `TEXT`
* **descricao** – `TEXT`

---

### `item_pedido`
Tabela associativa que resolve o relacionamento N:N entre `pedido` e `produto`.
* **id** (PK) – `SERIAL`
* **pedido_id** (FK → `pedido.id`) – `INTEGER` (NOT NULL)
* **produto_id** (FK → `produto.id`) – `INTEGER` (NOT NULL)
* **quantidade** – `INTEGER` (NOT NULL)

---

### `contato`
Gerencia as mensagens enviadas pelo formulário de atendimento ("Fale Conosco").
* **id** (PK) – `SERIAL`
* **nome** – `VARCHAR` (NOT NULL)
* **email** – `VARCHAR` (NOT NULL)
* **assunto** – `VARCHAR` (NOT NULL)
* **mensagem** – `TEXT` (NOT NULL)
* **criado_em** – `TIMESTAMP` (DEFAULT CURRENT_TIMESTAMP)

---

## 2. Resumo Notacional

* `cliente (id PK, nome, email, criado_em)`
* `pedido (id PK, cliente_id FK → cliente, valor_total, status, criado_em)`
* `produto (id PK, nome, category, price, image, descricao)`
* `item_pedido (id PK, pedido_id FK → pedido, produto_id FK → produto, quantidade)`
* `contato (id PK, nome, email, assunto, mensagem, criado_em)`