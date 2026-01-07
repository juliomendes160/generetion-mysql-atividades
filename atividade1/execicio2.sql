-- Criação do banco de dados
CREATE DATABASE db_ecommerce;
USE db_ecommerce;

-- Criação da tabela de produtos
CREATE TABLE produtos (
    id BIGINT AUTO_INCREMENT,
    nome VARCHAR(100) NOT NULL,
    categoria VARCHAR(50) NOT NULL,
    descricao VARCHAR(255),
    valor DECIMAL(10,2) NOT NULL,
    estoque INT NOT NULL,
    PRIMARY KEY (id)
);

-- Inserção de dados
INSERT INTO produtos (nome, categoria, descricao, valor, estoque) VALUES
("Notebook Dell", "Informática", "Notebook Dell Inspiron", 4500.00, 10),
("Mouse Logitech", "Periféricos", "Mouse sem fio", 150.00, 50),
("Teclado Mecânico", "Periféricos", "Teclado RGB mecânico", 650.00, 30),
("Monitor LG", "Informática", "Monitor 24 polegadas", 900.00, 15),
("Headset Gamer", "Áudio", "Headset com microfone", 350.00, 25),
("Smartphone Samsung", "Telefonia", "Galaxy S", 3200.00, 20),
("Cabo HDMI", "Acessórios", "Cabo HDMI 2m", 80.00, 100),
("SSD 1TB", "Armazenamento", "SSD NVMe 1TB", 750.00, 18);

-- Select produtos com valor maior que 500
SELECT * FROM produtos
WHERE valor > 500;

-- Select produtos com valor menor que 500
SELECT * FROM produtos
WHERE valor < 500;

-- Atualização de um registro
UPDATE produtos
SET valor = 299.90
WHERE id = 5;
