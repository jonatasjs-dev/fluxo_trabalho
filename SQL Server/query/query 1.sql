--create database teste;

use teste;

CREATE TABLE dbo.funcionario (
	id INT NOT NULL PRIMARY KEY CLUSTERED,
	nome VARCHAR(30) MASKED WITH (FUNCTION = 'partial(2,"xxxx",2)') not null,
	sexo VARCHAR(1),
	telefone NUMERIC,
	data_nascimento DATE
	);

	
	
	INSERT INTO dbo.funcionario(id,nome,sexo,telefone,data_nascimento)
	values
	(1, 'joãozinho piada', 'm',91121245, '1990-05-10');

	SELECT * FROM funcionario

	INSERT INTO dbo.funcionario(id,nome,sexo,telefone,data_nascimento)
	values
	(2, 'maria luiza', 'f',924589598, '1995-08-19'),
	(3, 'aldo mario', 'm',924589598, '1995-03-15'),
	(4, 'bebel carla', 'f',924589598, '1999-09-08'),
	(5, 'maria luiza', 'f',924589598, '2000-10-01')