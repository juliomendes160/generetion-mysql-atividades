-- Criação do banco de dados
CREATE DATABASE db_rh;
USE db_rh;

-- Criação da tabela de colaboradores
CREATE TABLE colaboradores (
    id BIGINT AUTO_INCREMENT,
    nome VARCHAR(100) NOT NULL,
    cargo VARCHAR(50) NOT NULL,
    departamento VARCHAR(50) NOT NULL,
    salario DECIMAL(10,2) NOT NULL,
    data_admissao DATE,
    PRIMARY KEY (id)
);

-- Inserção de dados
INSERT INTO colaboradores (nome, cargo, departamento, salario, data_admissao) VALUES
("Ana Souza", "Analista de RH", "Recursos Humanos", 2500.00, "2022-03-10"),
("Carlos Lima", "Auxiliar Administrativo", "Administrativo", 1800.00, "2021-07-05"),
("Mariana Alves", "Coordenadora", "Recursos Humanos", 3500.00, "2020-01-15"),
("João Pereira", "Assistente", "Financeiro", 1900.00, "2023-02-01"),
("Lucas Rocha", "Gerente", "Financeiro", 4800.00, "2019-09-20");

-- Select colaboradores com salário maior que 2000
SELECT * FROM colaboradores
WHERE salario > 2000;

-- Select colaboradores com salário menor que 2000
SELECT * FROM colaboradores
WHERE salario < 2000;

-- Atualização de um registro
UPDATE colaboradores
SET salario = 2200.00
WHERE id = 2;
