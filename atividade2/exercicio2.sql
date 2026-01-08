-- 1. Criar o banco de dados
CREATE DATABASE db_pizzaria_legal;
USE db_pizzaria_legal;

-- 2. Criar tabela tb_categorias
CREATE TABLE tb_categorias (
    id_categoria INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(50) NOT NULL,
    descricao VARCHAR(100)
);

-- 3. Criar tabela tb_pizzas
CREATE TABLE tb_pizzas (
    id_pizza INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(50) NOT NULL,
    preco DECIMAL(6,2) NOT NULL,
    tamanho VARCHAR(20) NOT NULL,
    ingredientes VARCHAR(200),
    categoria_id INT,
    FOREIGN KEY (categoria_id) REFERENCES tb_categorias(id_categoria)
);

-- 4. Inserir 5 registros em tb_categorias
INSERT INTO tb_categorias (nome, descricao) VALUES
('Salgada', 'Pizzas tradicionais com recheios salgados'),
('Doce', 'Pizzas com recheios doces e sobremesas'),
('Especial', 'Pizzas gourmet e com ingredientes especiais'),
('Vegetariana', 'Pizzas sem carne, com vegetais e queijos'),
('Brotinho', 'Pizzas individuais, pequenas');

-- 5. Inserir 8 registros em tb_pizzas
INSERT INTO tb_pizzas (nome, preco, tamanho, ingredientes, categoria_id) VALUES
('Margherita', 40.00, 'Grande', 'Molho de tomate, mussarela, manjericão', 1),
('Calabresa', 50.00, 'Grande', 'Calabresa, mussarela, cebola', 1),
('Chocolate', 55.00, 'Média', 'Chocolate, morango, leite condensado', 2),
('Romeu e Julieta', 60.00, 'Média', 'Queijo, goiabada', 2),
('Frango com Catupiry', 65.00, 'Grande', 'Frango desfiado, catupiry, milho', 3),
('Quatro Queijos', 70.00, 'Grande', 'Mussarela, provolone, gorgonzola, catupiry', 3),
('Veggie', 45.00, 'Grande', 'Tomate, cebola, pimentão, azeitona', 4),
('Brotinho Portuguesa', 25.00, 'Brotinho', 'Presunto, ovo, mussarela, tomate', 5);

-- 6. SELECT pizzas com valor > R$ 45,00
SELECT * FROM tb_pizzas
WHERE preco > 45.00;

-- 7. SELECT pizzas com valor entre R$ 50,00 e R$ 100,00
SELECT * FROM tb_pizzas
WHERE preco BETWEEN 50.00 AND 100.00;

-- 8. SELECT pizzas cujo nome possua a letra 'M' usando LIKE
SELECT * FROM tb_pizzas
WHERE nome LIKE '%M%' OR nome LIKE '%m%';

-- 9. SELECT usando INNER JOIN entre pizzas e categorias
SELECT p.nome AS pizza, p.preco, p.tamanho, p.ingredientes, c.nome AS categoria
FROM tb_pizzas p
INNER JOIN tb_categorias c ON p.categoria_id = c.id_categoria;

-- 10. SELECT usando INNER JOIN apenas para pizzas de uma categoria específica (Ex: Doce)
SELECT p.nome AS pizza, p.preco, p.tamanho, p.ingredientes, c.nome AS categoria
FROM tb_pizzas p
INNER JOIN tb_categorias c ON p.categoria_id = c.id_categoria
WHERE c.nome = 'Doce';
