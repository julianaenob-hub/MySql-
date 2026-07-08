CREATE DATABASE db_ecommerce;

USE db_ecommerce;

CREATE TABLE tb_produtos(
id bigint AUTO_INCREMENT,
nome Varchar(255) NOT NULL,
preco decimal(10,2) NOT NULL,
estoque int NOT NULL,
categoria Varchar(255) NOT NULL,
PRIMARY KEY (id)
);

INSERT INTO tb_produtos (nome, preco, estoque, categoria)
VALUES
("Camiseta Básica", 59.90, "50", "Camisetas"),
("Calça Jeans", 189.90, "10", "Calças"),
("Jaqueta Jeans", 329.90, "25", "Jaquetas"),
("Vestido Midi", 249.90, "6", "Vestidos"),
("Tênis Casual", 549.90, "80", "Calçados");

SELECT * FROM tb_produtos
WHERE preco > 500;

SELECT * FROM tb_produtos
WHERE preco < 500;

UPDATE tb_produtos
SET preco = 499.90
WHERE id = 5;

SELECT * FROM tb_produtos;