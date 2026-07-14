CREATE DATABASE db_faculdade;
USE db_faculdade;

DROP TABLE tb_aluno;

CREATE TABLE tb_curso (
	id_curso BIGINT AUTO_INCREMENT,
    nome VARCHAR(100) NOT NULL,
    carga_horaria BIGINT NOT NULL,
    PRIMARY KEY(id_curso)
);

CREATE TABLE tb_aluno (
	id_aluno BIGINT AUTO_INCREMENT,
    nome VARCHAR(100) NOT NULL,
    idade BIGINT NOT NULL,
    PRIMARY KEY(id_aluno),
    
    id_curso BIGINT,
    FOREIGN KEY (id_curso) REFERENCES tb_curso(id_curso)
);

INSERT INTO tb_curso (nome, carga_horaria) VALUES 
	('Desenvolvimento Web Fullstack', 400),
	('Banco de Dados Relacional', 120),
	('Lógica de Programação com Python', 80),
	('Análise e Desenvolvimento de Sistemas', 2000),
	('Ciência de Dados e Machine Learning', 350),
	('Segurança da Informação', 250),
	('Gestão de Projetos Ágeis', 100),
	('Design de Interfaces (UI/UX)', 150),
	('Engenharia de Software', 3200),
	('Redes de Computadores', 300);
    
INSERT INTO tb_aluno (nome, idade, id_curso) VALUES 
	('Ana Carolina Souza', 22, 1),      -- Matriculada em Desenvolvimento Web (id 1)
	('Carlos Eduardo Lima', 28, 4),     -- Matriculado em ADS (id 4)
	('Mariana Silva', 17, 1),           -- Matriculada em Desenvolvimento Web (id 1)
	('Pedro Henrique Santos', 30, 2),   -- Matriculado em Banco de Dados (id 2)
	('Beatriz Costa', 24, 5),           -- Matriculada em Ciência de Dados (id 5)
	('Lucas Martins', 21, 9),           -- Matriculado em Eng. de Software (id 9)
	('Fernanda Almeida', 26, 3),        -- Matriculada em Lógica com Python (id 3)
	('Rafael Oliveira', 23, 4),         -- Matriculado em ADS (id 4)
	('Juliana Pereira', 27, 8),         -- Matriculada em UI/UX (id 8)
	('Diego Fernandes', 25, 7);         -- Matriculado em Projetos Ágeis (id 7)
    
-- Liste todos os registros.
SELECT * FROM tb_curso;
SELECT * FROM tb_aluno;

-- Filtre os alunos maiores de idade.
SELECT * FROM tb_aluno WHERE idade >= 18;

-- Atualize um registro identificando-o por uma condição específica.
UPDATE tb_aluno
SET idade = 23
WHERE id_aluno = 3;

-- Remova um registro identificando-o por uma condição específica.

DELETE FROM tb_aluno
WHERE id_aluno = 10;

-- Crie uma consulta relacionando as tabelas de aluno e curso.
SELECT * FROM tb_aluno INNER JOIN tb_curso
ON tb_aluno.id_curso = tb_curso.id_curso;

SELECT 
    CONCAT('Aluno: ', tb_aluno.nome, 
           ' | Idade: ', tb_aluno.idade, 
           ' | Curso: ', tb_curso.nome, 
           ' | Carga Horária: ', tb_curso.carga_horaria) AS 'Relatorio_Matricula'
FROM tb_aluno 
INNER JOIN tb_curso 
    ON tb_aluno.id_curso = tb_curso.id_curso;