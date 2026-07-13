CREATE DATABASE db_pizzaria_legal;

USE db_pizzaria_legal;

CREATE TABLE tb_categorias (
id bigint AUTO_INCREMENT,
nome varchar(255) NOT NULL,
tamanho varchar(50) NOT NULL,
descricao varchar(255) NOT NULL,
disponivel BOOLEAN DEFAULT TRUE,
PRIMARY KEY (id)
);

CREATE TABLE tb_pizzas (
id bigint AUTO_INCREMENT,
nome varchar(255) NOT NULL,
ingredientes varchar(255) NOT NULL,
valor DECIMAL (6,2) NOT NULL,
borda_recheada BOOLEAN DEFAULT TRUE,
categoria_id BIGINT,
PRIMARY KEY (id),
FOREIGN KEY (categoria_id) REFERENCES tb_categorias(id)
);

INSERT INTO tb_categorias (nome, tamanho, descricao, disponivel)
VALUES
("Tradicional", "Grande", "Pizzas tradicionais", TRUE),
("Especial", "Grande", "Pizzas com ingredientes especiais", TRUE),
("Doce", "Broto", "Pizzas doces", TRUE),
("Vegetariana", "Média", "Pizzas sem carne", TRUE),
("Premium", "Família", "Pizzas gourmet", TRUE),
("Fit", "Média", "Pizzas com ingredientes leves e integrais", TRUE);

INSERT INTO tb_pizzas (nome, ingredientes, valor, borda_recheada, categoria_id)
VALUES
("Calabresa", "Calabresa, cebola e mussarela", 49.90, TRUE, 1),
("Portuguesa", "Presunto, ovos, cebola e ervilha", 59.90, FALSE, 1),
("Marguerita", "Mussarela, tomate e manjericão", 54.90, TRUE, 2),
("Frango com Catupiry", "Frango desfiado e Catupiry", 69.90, TRUE, 2),
("Chocolate", "Chocolate ao leite", 52.90, FALSE, 3),
("Romeu e Julieta", "Queijo e goiabada", 55.90, TRUE, 3),
("Vegetariana", "Brócolis, milho, tomate e mussarela", 58.90, FALSE, 4),
("Pepperoni Premium", "Pepperoni e queijo especial", 89.90, TRUE, 5),
("Fit de Atum", "Atum, tomate e cebola roxa", 64.90, FALSE, 6),
("Mussarela Especial", "Mussarela, tomate e orégano", 47.90, TRUE, 2);

SELECT * FROM tb_pizzas
WHERE valor > 45.00;

SELECT * FROM tb_pizzas
WHERE valor BETWEEN 50.00 AND 100.00;

SELECT * FROM tb_pizzas
WHERE nome LIKE "%M%";

SELECT
tb_pizzas.nome,
tb_pizzas.valor,
tb_categorias.nome AS categoria
FROM tb_pizzas
INNER JOIN tb_categorias
ON tb_pizzas.categoria_id = tb_categorias.id;

SELECT
tb_pizzas.nome,
tb_pizzas.valor,
tb_categorias.nome AS categoria
FROM tb_pizzas
INNER JOIN tb_categorias
ON tb_pizzas.categoria_id = tb_categorias.id
WHERE tb_categorias.nome = "Doce";

SELECT * FROM tb_pizzas
ORDER BY valor DESC;

SELECT COUNT(*) AS quantidade_pizzas
FROM tb_pizzas;

SELECT AVG(valor) AS preco_medio
FROM tb_pizzas;

SELECT * FROM tb_pizzas
WHERE borda_recheada = TRUE;





