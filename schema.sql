-- =========================================================================
-- SUPLEFITVERSE - SCRIPT UNIFICADO DE CRIAÇÃO, ESTRUTURA E CARGA DE DADOS
-- =========================================================================

-- 1. REMOÇÃO DE TABELAS EXISTENTES (CASO NECESSÁRIO PARA RESET)
DROP TABLE IF EXISTS itens_pedido CASCADE;
DROP TABLE IF EXISTS pedidos CASCADE;
DROP TABLE IF EXISTS contatos CASCADE;
DROP TABLE IF EXISTS clientes CASCADE;
DROP TABLE IF EXISTS produtos CASCADE;

-- =========================================================================
-- 2. CRIAÇÃO DAS TABELAS (ESTRUTURA RELACIONAL EM 3FN)
-- =========================================================================

-- Tabela de Produtos (Catálogo de Suplementos)
CREATE TABLE produtos (
    id INT PRIMARY KEY,
    nome VARCHAR(200) NOT NULL,
    category VARCHAR(50) NOT NULL,
    price NUMERIC(10,2) NOT NULL CHECK (price >= 0),
    image TEXT,
    descricao TEXT
);

-- Tabela de Clientes
CREATE TABLE clientes (
    id SERIAL PRIMARY KEY,
    nome VARCHAR(150) NOT NULL,
    email VARCHAR(150) UNIQUE NOT NULL,
    criado_em TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- Tabela de Pedidos
CREATE TABLE pedidos (
    id SERIAL PRIMARY KEY,
    cliente_id INTEGER NOT NULL REFERENCES clientes(id) ON DELETE CASCADE,
    valor_total NUMERIC(10,2) NOT NULL CHECK (valor_total >= 0),
    status VARCHAR(50) NOT NULL DEFAULT 'Simulacao',
    criado_em TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- Tabela de Itens do Pedido (Associação N:N entre Pedidos e Produtos)
CREATE TABLE itens_pedido (
    id SERIAL PRIMARY KEY,
    pedido_id INTEGER NOT NULL REFERENCES pedidos(id) ON DELETE CASCADE,
    produto_id INTEGER NOT NULL REFERENCES produtos(id) ON DELETE RESTRICT,
    quantidade INTEGER NOT NULL CHECK (quantidade > 0)
);

-- Tabela de Contatos (Formulário Fale Conosco)
CREATE TABLE contatos (
    id SERIAL PRIMARY KEY,
    nome VARCHAR(150) NOT NULL,
    email VARCHAR(150) NOT NULL,
    assunto VARCHAR(150) DEFAULT 'Geral',
    mensagem TEXT NOT NULL,
    criado_em TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- =========================================================================
-- 3. CRIAÇÃO DE ÍNDICES DE OTIMIZAÇÃO
-- =========================================================================

-- Índice composto para consultas frequentes de pedidos por status e data
CREATE INDEX idx_pedidos_status_criado_em 
ON pedidos (status, criado_em DESC);

-- =========================================================================
-- 4. INSERÇÃO DE DADOS DE DEMONSTRAÇÃO (SEED)
-- =========================================================================

-- Inserindo os 24 Produtos Oficiais do Catálogo
INSERT INTO produtos (id, nome, category, price, image, descricao) VALUES
(1, 'Whey 100% Black Skull 900g', 'whey', 227.00, 'whey1.jpg', 'Proteína concentrada de alta qualidade.'),
(2, 'Whey Protein Concentrado Growth 900g', 'whey', 240.00, 'whey2.jpg', 'Excelente custo-benefício para ganho de massa muscular.'),
(3, 'Whey Iso Hydro Pro 900g Premium', 'whey', 289.90, 'whey3.jpg', 'Isolado e hidrolisado com pureza máxima.'),
(4, 'Whey 3VS Nutrition 1kg', 'whey', 199.90, 'whey4.jpg', 'Blend proteico para nutrição avançada.'),
(5, 'Creatina Monohidratada 300g', 'creatina', 119.90, 'creatina1.jpg', 'Creatina pura para aumento de força e explosão.'),
(6, 'Creatina Creapure Ultra Pure 250g', 'creatina', 149.90, 'creatina2.jpg', 'Creatina monohidratada com selo internacional Creapure.'),
(7, 'Creatina Micronizada Power 500g', 'creatina', 179.00, 'creatina3.jpg', 'Rápida absorção para treinos de alta intensidade.'),
(8, 'Creatina Hardcore Max 250g', 'creatina', 99.90, 'creatina4.jpg', 'Auxilia no desempenho físico e ganho de força.'),
(9, 'Pré-Workout Max Titanium 300g', 'pretreino', 175.00, 'pre1.jpg', 'Foco extremo e energia prolongada.'),
(10, 'Pré-Treino Venom Explosion 300g', 'pretreino', 169.90, 'pre2.jpg', 'Pomp muscular e máxima disposição.'),
(11, 'Pré-Treino Night Focus Zero Cafeína', 'pretreino', 155.00, 'pre3.jpg', 'Energia para treinos noturnos sem atrapalhar o sono.'),
(12, 'Hórus Pré-Treino Max Titanium 150g', 'pretreino', 98.00, 'pre4.jpg', 'Disposição diária com excelente fórmula.'),
(13, 'Hipercalórico Mass Monster 3kg', 'hipercalorico', 145.00, 'mass1.jpg', 'Massa e calorias de qualidade para ganho de peso.'),
(14, 'Super Mass Gainer 6000 3kg', 'hipercalorico', 189.90, 'mass2.jpg', 'Suporte calórico avançado para atletas.'),
(15, 'Hipercalórico Anabolic Mass 1.5kg', 'hipercalorico', 99.00, 'mass3.jpg', 'Fórmula equilibrada de carboidratos e proteínas.'),
(16, 'Mass Titanium 17500 3kg', 'hipercalorico', 129.90, 'mass4.jpg', 'Hipercalórico clássico para ganho de massa muscular.'),
(17, 'Coqueteleira SupleFitVerse Pro 700ml', 'coqueteleira', 49.90, 'shaker1.jpg', 'Resistente, estilosa e com tampa antivazamento.'),
(18, 'Coqueteleira Shaker Dual 800ml', 'coqueteleira', 69.90, 'shaker2.jpg', 'Compartimentos duplos para suplementos extras.'),
(19, 'Coqueteleira Térmica Inox 750ml', 'coqueteleira', 89.90, 'shaker3.jpg', 'Mantém sua bebida gelada por muito mais tempo.'),
(20, 'Coqueteleira Dosadora 3 Compartimentos', 'coqueteleira', 39.90, 'shaker4.jpg', 'Praticidade total para o transporte de doses.'),
(21, 'Power Protein Bar 90g', 'barras', 120.17, 'bar1.jpg', 'Caixa com barras proteicas saborosas.'),
(22, 'Power Protein Bar 41g', 'barras', 92.80, 'bar2.jpg', 'Lanche prático rico em proteínas.'),
(23, 'Power Protein Crisp', 'barras', 88.72, 'bar3.jpg', 'Textura crocante com alto teor proteico.'),
(24, 'Top Whey Bar 41g', 'barras', 80.55, 'bar4.jpg', 'Snack saudável para qualquer hora do dia.');

-- Inserindo Clientes de Demonstração
INSERT INTO clientes (nome, email) VALUES
('Carlos Silva', 'carlos.silva@email.com'),
('Mariana Souza', 'mariana.souza@email.com');

-- Inserindo Pedidos de Demonstração
INSERT INTO pedidos (cliente_id, valor_total, status) VALUES
(1, 319.70, 'Confirmado'),
(2, 289.90, 'Simulacao');

-- Inserindo Itens dos Pedidos
INSERT INTO itens_pedido (pedido_id, produto_id, quantidade) VALUES
(1, 6, 1), -- 1x Creatina Creapure no Pedido 1
(1, 17, 2), -- 2x Coqueteleiras Pro no Pedido 1
(2, 3, 1); -- 1x Whey Iso Hydro Pro no Pedido 2

-- Inserindo Contatos de Demonstração
INSERT INTO contatos (nome, email, assunto, mensagem) VALUES
('Fernanda Lima', 'fernanda@email.com', 'Dúvida sobre entrega', 'Gostaria de saber o prazo de entrega para o cep 01001-000.');
