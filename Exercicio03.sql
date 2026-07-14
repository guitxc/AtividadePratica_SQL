CREATE DATABASE db_loja;
USE db_loja;

DROP TABLE IF EXISTS tb_produto;
DROP TABLE IF EXISTS tb_categoria;

CREATE TABLE tb_categoria (
    id_categoria BIGINT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL
);

CREATE TABLE tb_produto (
    id_produto BIGINT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    preco DECIMAL(10,2) NOT NULL,
    id_categoria BIGINT,
    FOREIGN KEY (id_categoria) REFERENCES tb_categoria(id_categoria)
);

INSERT INTO tb_categoria (nome) VALUES 
('Informática'),
('Eletrônicos'),
('Móveis para Escritório'),
('Papelaria');

INSERT INTO tb_produto (nome, preco, id_categoria) VALUES 
('Teclado Mecânico', 120.00, 1),
('Mouse Gamer', 85.50, 1),
('Monitor 24 polegadas', 850.00, 1),
('Smart TV 50', 2500.00, 2),
('Smartphone', 1800.00, 2),
('Cadeira Ergonômica', 600.00, 3),
('Mesa de Computador', 450.00, 3),
('Caderno Universitário', 25.00, 4);

SELECT * FROM tb_produto;

SELECT * FROM tb_produto WHERE preco > 500.00;

UPDATE tb_produto 
SET preco = 150.00 
WHERE id_produto = 1;

DELETE FROM tb_produto 
WHERE id_produto = 8;

SELECT 
    CONCAT('Produto: ', tb_produto.nome, 
           ' | Preço: ', tb_produto.preco, 
           ' | Categoria: ', tb_categoria.nome) AS 'Relatorio_Loja'
FROM tb_produto 
INNER JOIN tb_categoria 
    ON tb_produto.id_categoria = tb_categoria.id_categoria;