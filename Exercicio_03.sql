CREATE DATABASE db_escola;

USE db_escola;

CREATE TABLE tb_estudantes (
id bigint AUTO_INCREMENT,
nome Varchar(255) NOT NULL,
idade int NOT NULL,
turma Varchar(50) NOT NULL,
nota decimal(3,1) NOT NULL,
PRIMARY KEY(id)
);

INSERT INTO tb_estudantes (nome, idade, turma, nota)
VALUES
("Ana", 15, "1ºA", 8.5),
("Bruno", 16, "2ºA", 6.5),
("Carla", 15, "1ºB", 9.0),
("Diego", 17, "3ºA", 5.8),
("Eduarda", 16, "2ºB", 7.2),
("Felipe", 15, "1ºA", 6.9),
("Gabriela", 17, "3ºB", 8.0),
("Henrique", 16, "2ºA", 4.5);

SELECT * FROM tb_estudantes
WHERE nota > 7.0;
 
SELECT * FROM tb_estudantes
WHERE nota < 7.0;

UPDATE tb_estudantes
SET nota = 7.5
WHERE id = 2;


SELECT * FROM tb_estudantes;