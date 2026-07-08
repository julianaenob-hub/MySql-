CREATE DATABASE db_recursos_humanos;

USE db_recursos_humanos;

CREATE TABLE tb_colaboradores(
id bigint AUTO_INCREMENT,
nome Varchar(255) NOT NULL,
salario decimal(10,2) NOT NULL,
cargo Varchar(255) NOT NULL,
idade int,
PRIMARY KEY(id)
);

INSERT INTO tb_colaboradores (nome, salario, cargo, idade)
VALUES
("Juliana", 3500.00, "Desenvolvedora", 26),
("Ana", 1800.00, "Auxiliar Administrativo", 22),
("Carlos", 5500.00, "Analista de Sistemas", 30),
("Mariana", 1500.00, "Estagiária", 20),
("Pedro", 2500.00, "Assistente Financeiro", 28);

SELECT * FROM tb_colaboradores
WHERE salario > 2000;

SELECT * FROM tb_colaboradores
WHERE salario < 2000;

UPDATE tb_colaboradores
SET salario = 2200.00
WHERE id = 2;

SELECT * FROM tb_colaboradores;

