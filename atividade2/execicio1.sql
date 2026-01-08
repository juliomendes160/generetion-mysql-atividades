-- 1. Criar o banco de dados
CREATE DATABASE db_generation_game_online;
USE db_generation_game_online;

-- 2. Criar tabela tb_classes
CREATE TABLE tb_classes (
    id_class INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(50) NOT NULL,
    descricao VARCHAR(100)
);

-- 3. Criar tabela tb_personagens
CREATE TABLE tb_personagens (
    id_personagem INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(50) NOT NULL,
    poder_ataque INT NOT NULL,
    poder_defesa INT NOT NULL,
    nivel INT NOT NULL,
    classe_id INT,
    FOREIGN KEY (classe_id) REFERENCES tb_classes(id_class)
);

-- 4. Inserir 5 registros em tb_classes
INSERT INTO tb_classes (nome, descricao) VALUES
('Guerreiro', 'Especialista em combate corpo a corpo'),
('Mago', 'Usuário de magia ofensiva e defensiva'),
('Arqueiro', 'Especialista em ataques à distância'),
('Ladino', 'Especialista em furtividade e ataques críticos'),
('Clérigo', 'Suporte e cura de aliados');

-- 5. Inserir 8 registros em tb_personagens
INSERT INTO tb_personagens (nome, poder_ataque, poder_defesa, nivel, classe_id) VALUES
('Catarina', 2500, 1500, 10, 1),
('Leon', 1800, 1700, 12, 1),
('Merlin', 3000, 1200, 15, 2),
('Celeste', 2200, 1100, 14, 2),
('Robin', 1900, 1300, 11, 3),
('Clara', 2100, 1400, 13, 3),
('Shade', 2000, 1600, 12, 4),
('Lúcio', 1500, 1800, 10, 5);

-- 6. SELECT personagens com poder de ataque > 2000
SELECT * FROM tb_personagens
WHERE poder_ataque > 2000;

-- 7. SELECT personagens com poder de defesa entre 1000 e 2000
SELECT * FROM tb_personagens
WHERE poder_defesa BETWEEN 1000 AND 2000;

-- 8. SELECT personagens cujo nome possua a letra 'C' usando LIKE
SELECT * FROM tb_personagens
WHERE nome LIKE '%C%' OR nome LIKE '%c%';

-- 9. SELECT usando INNER JOIN entre personagens e classes
SELECT p.nome AS personagem, p.nivel, p.poder_ataque, p.poder_defesa, c.nome AS classe
FROM tb_personagens p
INNER JOIN tb_classes c ON p.classe_id = c.id_class;

-- 10. SELECT usando INNER JOIN apenas para personagens de uma classe específica (Ex: Arqueiro)
SELECT p.nome AS personagem, p.nivel, p.poder_ataque, p.poder_defesa, c.nome AS classe
FROM tb_personagens p
INNER JOIN tb_classes c ON p.classe_id = c.id_class
WHERE c.nome = 'Arqueiro';
