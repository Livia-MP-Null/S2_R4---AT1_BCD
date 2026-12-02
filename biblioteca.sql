CREATE DATABASE IF NOT EXISTS biblioteca;
USE biblioteca;

-- 1. Tabela alunos
CREATE TABLE alunos (
    id_aluno INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(100) NOT NULL,
    matricula VARCHAR(20) NOT NULL UNIQUE,
    email VARCHAR(150) NULL,
    data_cad TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 2. Tabela livros
CREATE TABLE livros (
    id_livro INT PRIMARY KEY AUTO_INCREMENT,
    titulo VARCHAR(150) NOT NULL,
    autor VARCHAR(100) NOT NULL,
    ano_publicacao YEAR NOT NULL,
    data_cad TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 3. Tabela emprestimos
CREATE TABLE emprestimos (
    id_emprestimo INT PRIMARY KEY AUTO_INCREMENT,
    id_aluno INT NOT NULL,
    data_emprestimo DATE NOT NULL,
    data_devolucao DATE NULL,
    data_cad TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (id_aluno) REFERENCES alunos (id_aluno) ON DELETE RESTRICT ON UPDATE CASCADE
);

-- 4. Tabela itens_emprestimo
CREATE TABLE itens_emprestimo (
    id_emprestimo INT NOT NULL,
    id_livro INT NOT NULL,
    PRIMARY KEY (id_emprestimo, id_livro),
    FOREIGN KEY (id_emprestimo) REFERENCES emprestimos (id_emprestimo) ON DELETE CASCADE ON UPDATE CASCADE,
    FOREIGN KEY (id_livro) REFERENCES livros (id_livro) ON DELETE RESTRICT ON UPDATE CASCADE
);

-- INSERTS INDIVIDUAIS: ALUNOS (3 registros)
INSERT INTO alunos (nome, matricula, email) VALUES ('Carlos', '1', 'carlos@gmail.com');
INSERT INTO alunos (nome, matricula, email) VALUES ('Jonas', '2', 'jorge@gmail.com');
INSERT INTO alunos (nome, matricula, email) VALUES ('Zoe', '3', 'zoe@gmail.com');

-- INSERTS INDIVIDUAIS: LIVROS (10 registros - anos >= 1901 para compatibilidade com YEAR no MySQL)
INSERT INTO livros (titulo, autor, ano_publicacao) VALUES ('1984', 'George Orwell', 1949);
INSERT INTO livros (titulo, autor, ano_publicacao) VALUES ('O Alquimista', 'Paulo Coelho', 1988);
INSERT INTO livros (titulo, autor, ano_publicacao) VALUES ('Ensaio sobre a Cegueira', 'José Saramago', 1995);
INSERT INTO livros (titulo, autor, ano_publicacao) VALUES ('Grande Sertão: Veredas', 'João Guimarães Rosa', 1956);
INSERT INTO livros (titulo, autor, ano_publicacao) VALUES ('Capitães da Areia', 'Jorge Amado', 1937);
INSERT INTO livros (titulo, autor, ano_publicacao) VALUES ('Vidas Secas', 'Graciliano Ramos', 1938);
INSERT INTO livros (titulo, autor, ano_publicacao) VALUES ('A Hora da Estrela', 'Clarice Lispector', 1977);
INSERT INTO livros (titulo, autor, ano_publicacao) VALUES ('O Senhor dos Anéis', 'J. R. R. Tolkien', 1954);
INSERT INTO livros (titulo, autor, ano_publicacao) VALUES ('Cem Anos de Solidão', 'Gabriel García Márquez', 1967);
INSERT INTO livros (titulo, autor, ano_publicacao) VALUES ('A Revolução dos Bichos', 'George Orwell', 1945);

-- INSERTS INDIVIDUAIS: EMPRÉSTIMOS (15 registros em 3 meses diferentes)
-- Mês 1: Janeiro
INSERT INTO emprestimos (id_aluno, data_emprestimo, data_devolucao) VALUES (1, '2026-01-05', '2026-01-20');
INSERT INTO emprestimos (id_aluno, data_emprestimo, data_devolucao) VALUES (2, '2026-01-10', '2026-01-25');
INSERT INTO emprestimos (id_aluno, data_emprestimo, data_devolucao) VALUES (3, '2026-01-12', '2026-01-27');
INSERT INTO emprestimos (id_aluno, data_emprestimo, data_devolucao) VALUES (1, '2026-01-18', '2026-02-02');
INSERT INTO emprestimos (id_aluno, data_emprestimo, data_devolucao) VALUES (2, '2026-01-22', '2026-02-06');

-- Mês 2: Fevereiro
INSERT INTO emprestimos (id_aluno, data_emprestimo, data_devolucao) VALUES (3, '2026-02-02', '2026-02-17');
INSERT INTO emprestimos (id_aluno, data_emprestimo, data_devolucao) VALUES (1, '2026-02-05', '2026-02-20');
INSERT INTO emprestimos (id_aluno, data_emprestimo, data_devolucao) VALUES (2, '2026-02-11', '2026-02-26');
INSERT INTO emprestimos (id_aluno, data_emprestimo, data_devolucao) VALUES (3, '2026-02-15', '2026-03-02');
INSERT INTO emprestimos (id_aluno, data_emprestimo, data_devolucao) VALUES (1, '2026-02-20', NULL);

-- Mês 3: Março
INSERT INTO emprestimos (id_aluno, data_emprestimo, data_devolucao) VALUES (2, '2026-03-03', '2026-03-18');
INSERT INTO emprestimos (id_aluno, data_emprestimo, data_devolucao) VALUES (3, '2026-03-05', '2026-03-20');
INSERT INTO emprestimos (id_aluno, data_emprestimo, data_devolucao) VALUES (1, '2026-03-12', NULL);
INSERT INTO emprestimos (id_aluno, data_emprestimo, data_devolucao) VALUES (2, '2026-03-19', NULL);
INSERT INTO emprestimos (id_aluno, data_emprestimo, data_devolucao) VALUES (3, '2026-03-25', NULL);

-- INSERTS INDIVIDUAIS: ITENS_EMPRESTIMO
INSERT INTO itens_emprestimo (id_emprestimo, id_livro) VALUES (1, 1);
INSERT INTO itens_emprestimo (id_emprestimo, id_livro) VALUES (2, 3);
INSERT INTO itens_emprestimo (id_emprestimo, id_livro) VALUES (3, 5);
INSERT INTO itens_emprestimo (id_emprestimo, id_livro) VALUES (4, 2);
INSERT INTO itens_emprestimo (id_emprestimo, id_livro) VALUES (5, 7);
INSERT INTO itens_emprestimo (id_emprestimo, id_livro) VALUES (6, 4);
INSERT INTO itens_emprestimo (id_emprestimo, id_livro) VALUES (7, 1);
INSERT INTO itens_emprestimo (id_emprestimo, id_livro) VALUES (8, 6);
INSERT INTO itens_emprestimo (id_emprestimo, id_livro) VALUES (9, 9);
INSERT INTO itens_emprestimo (id_emprestimo, id_livro) VALUES (10, 10);
INSERT INTO itens_emprestimo (id_emprestimo, id_livro) VALUES (11, 8);
INSERT INTO itens_emprestimo (id_emprestimo, id_livro) VALUES (12, 2);
INSERT INTO itens_emprestimo (id_emprestimo, id_livro) VALUES (13, 3);
INSERT INTO itens_emprestimo (id_emprestimo, id_livro) VALUES (14, 5);
INSERT INTO itens_emprestimo (id_emprestimo, id_livro) VALUES (15, 7);

-- CONSULTAS SOLICITADAS
SELECT titulo, autor FROM livros;
SELECT * FROM emprestimos ORDER BY data_emprestimo ASC;
