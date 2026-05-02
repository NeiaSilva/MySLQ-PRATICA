
-- create
CREATE TABLE turma (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(50) NOT NULL,
    periodo VARCHAR(10) NOT NULL
);

CREATE TABLE aluno (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(50) NOT NULL,
    idade INT,
    email VARCHAR(100),
    turma_id INT,
    FOREIGN KEY (turma_id) REFERENCES turma(id)
);

-- Inserindo turmas
INSERT INTO turma (nome, periodo) VALUES ('Turma A', 'Manhã');
INSERT INTO turma (nome, periodo) VALUES ('Turma B', 'Tarde');

-- Inserindo alunos
INSERT INTO aluno (nome, idade, email, turma_id)
VALUES ('Carlos Silva', 20, 'carlos@email.com', 1);

INSERT INTO aluno (nome, idade, email, turma_id)
VALUES ('Maria Souza', 22, 'maria@email.com', 1);

INSERT INTO aluno (nome, idade, email, turma_id)
VALUES ('João Pereira', 19, 'joao@email.com', 2);

INSERT INTO turma (nome, periodo) VALUES
('Engenharia de Software', '2024.2'),
('Banco de Dados', '2024.2'),
('Análise e Desenvolvimento de Sistemas', '2024.2'),
('Ciência de Dados', '2024.2'),
('Rede de Computadores', '2025.1');

-- Inserir dados na tabela aluno
INSERT INTO aluno (nome, idade, email, turma_id) VALUES
('João Carvalho', 25, 'joao@gran.com', 1),
('Maria Luchesse', 18, 'maria@gran.com', 2),
('Miguel Luchesse', 18, 'miguel@gran.com', 4),
('Laura Nunes', 21, 'laura@gran.com', 3),
('José Cláudio Silva', 20, 'jclaudios@gran.com', 7),
('Maria Antonieta Gomes', 17, 'magomes@gran.com', 7);

UPDATE turma
SET periodo = '2025.1'
WHERE nome = 'Banco de Dados';

UPDATE aluno
SET email = 'joao.carvalho@email.com'
WHERE nome = 'Joãp Carvalho';

DELETE FROM turma
WHERE nome = 'Ciência de Dados';

DELETE FROM aluno
WHERE nome = 'Miguel Luchesse';

SELECT * FROM turma;
SELECT * FROM aluno;

SELECT aluno.nome, aluno.idade, turma.nome AS turma, turma.periodo
FROM aluno
JOIN turma ON aluno.turma_id = turma.id;

SELECT nome, idade FROM aluno
WHERE idade > 20;

-- Ver todas a;
SELECT * FROM turma;

-- Ver todos os alunos
SELECT * FROM aluno;

-- Ver alunos junto com suas turmas
SELECT aluno.nome, aluno.idade, turma.nome AS turma, turma.periodo
FROM aluno
JOIN turma ON aluno.turma_id = turma.id;