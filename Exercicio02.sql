CREATE DATABASE db_empresa;
USE db_empresa;

CREATE TABLE tb_departamento (
    id_departamento BIGINT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL
);

CREATE TABLE tb_funcionario (
    id_funcionario BIGINT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    salario DECIMAL(10,2) NOT NULL,
    id_departamento BIGINT,
    
    FOREIGN KEY (id_departamento) REFERENCES tb_departamento(id_departamento)
);

INSERT INTO tb_departamento (nome) VALUES 
('Recursos Humanos'),
('Tecnologia da Informação'),
('Financeiro'),
('Vendas e Marketing');

INSERT INTO tb_funcionario (nome, salario, id_departamento) VALUES 
('Alice Silva', 3500.00, 1),       -- RH
('Bruno Costa', 7500.50, 2),       -- TI
('Carla Mendes', 4200.00, 3),      -- Financeiro
('Diego Souza', 3100.00, 4),       -- Vendas
('Eva Rodrigues', 8200.00, 2),     -- TI
('Fábio Lima', 3800.00, 1);        -- RH

-- Liste todos os funcionários.
SELECT * FROM tb_funcionario;

-- Filtre os funcionários com salário maior que um valor definido.
SELECT * FROM tb_funcionario WHERE salario > 4000.00;

-- Atualize o salário de um funcionário identificando-o por uma condição específica.
UPDATE tb_funcionario SET salario = 10000.00
WHERE id_funcionario = 1;

-- Remova um funcionário identificando-o por uma condição específica.
DELETE FROM tb_funcionario WHERE id_funcionario = 6;

-- Crie uma consulta relacionando as tabelas de funcionário e departamento.
SELECT * FROM tb_funcionario INNER JOIN tb_departamento
ON tb_funcionario.id_departamento = tb_departamento.id_departamento;

SELECT 
    CONCAT('Funcionário: ', tb_funcionario.nome, 
           ' | Salário: R$ ', tb_funcionario.salario, 
           ' | Departamento: ', tb_departamento.nome) AS 'Relatorio_Funcionario'
FROM tb_funcionario 
INNER JOIN tb_departamento 
    ON tb_funcionario.id_departamento = tb_departamento.id_departamento;