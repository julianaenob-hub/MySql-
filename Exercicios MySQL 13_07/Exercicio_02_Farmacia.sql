CREATE DATABASE db_farmacia_bem_estar;

USE db_farmacia_bem_estar;

CREATE TABLE tb_categorias(
id BIGINT AUTO_INCREMENT,
nome VARCHAR(255) NOT NULL,
descricao VARCHAR(255) NOT NULL,
setor VARCHAR(100) NOT NULL,
disponivel BOOLEAN DEFAULT TRUE,

PRIMARY KEY(id)
);

CREATE TABLE tb_produtos(
id BIGINT AUTO_INCREMENT,
nome VARCHAR(255) NOT NULL,
fabricante VARCHAR(255) NOT NULL,
preco DECIMAL(6,2) NOT NULL,
estoque INT NOT NULL,
controlado BOOLEAN DEFAULT FALSE,
categoria_id BIGINT,

PRIMARY KEY(id),
FOREIGN KEY(categoria_id) REFERENCES tb_categorias(id)
);

INSERT INTO tb_categorias(nome, descricao, setor, disponivel)
VALUES
("Medicamentos","Medicamentos em geral","Farmácia",TRUE),
("Cosméticos","Produtos de beleza","Perfumaria",TRUE),
("Higiene","Produtos de higiene pessoal","Higiene",TRUE),
("Infantil","Produtos para bebês","Infantil",FALSE),
("Vitaminas","Suplementos vitamínicos","Suplementos", TRUE),
("Ortopedia","Produtos ortopédicos","Saúde",FALSE);

INSERT INTO tb_produtos(nome,fabricante,preco,estoque,controlado,categoria_id)
VALUES
("Dipirona","Neo Química",12.50,80,FALSE,1),
("Paracetamol","EMS",18.90,60,FALSE,1),
("Protetor Solar","Nivea",65.90,30,FALSE,2),
("Shampoo Anticaspa","Clear",34.90,40,FALSE,3),
("Creme Hidratante","Nivea",58.90,25,FALSE,2),
("Vitamina C","Cimed",45.00,70,FALSE,5),
("Fralda Infantil","Pampers",72.90,35,FALSE,4),
("Muleta","Mercur",95.00,15,FALSE,6),
("Colágeno","Lavitan",59.90,20,FALSE,5),
("Pomada Dermatológica","EMS",27.90,45,TRUE,1);

SELECT * FROM tb_produtos
WHERE preco > 50.00;

SELECT * FROM tb_produtos
WHERE preco BETWEEN 5.00 AND 60.00;

SELECT * FROM tb_produtos
WHERE nome LIKE "%C%";

SELECT
tb_produtos.nome,
tb_produtos.preco,
tb_categorias.nome AS categoria
FROM tb_produtos
INNER JOIN tb_categorias
ON tb_produtos.categoria_id = tb_categorias.id;

SELECT
tb_produtos.nome,
tb_produtos.preco,
tb_categorias.nome AS categoria
FROM tb_produtos
INNER JOIN tb_categorias
ON tb_produtos.categoria_id = tb_categorias.id
WHERE tb_categorias.nome = "Cosméticos";

SELECT * FROM tb_produtos
ORDER BY preco DESC;

SELECT COUNT(*) AS quantidade_produtos
FROM tb_produtos;

SELECT AVG(preco) AS preco_medio
FROM tb_produtos;

SELECT * FROM tb_produtos
WHERE controlado = TRUE;

SELECT
tb_categorias.nome AS categoria,
COUNT(tb_produtos.id) AS quantidade
FROM tb_categorias
INNER JOIN tb_produtos
ON tb_categorias.id = tb_produtos.categoria_id
GROUP BY tb_categorias.nome;

