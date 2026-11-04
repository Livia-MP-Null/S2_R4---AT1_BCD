CREATE TABLE ALUNOS (
    ID_aluno INT PRIMARY KEY,
    nome VARCHAR(255) NOT NULL,
    matricula VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NULL,
    data_cad TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE LIVROS (
    ID_livro INT PRIMARY KEY,
    titulo VARCHAR(255) NOT NULL,
    autor VARCHAR(255) NOT NULL,
    ano_publicacao DATE NOT NULL,
    data_cad TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE EMPRESTIMO (
    ID_emprestimo INT  PRIMARY KEY,
    ID_aluno INT NOT NULL,
    data_emprestimo DATE NOT NULL,
    data_devolucao DATE NULL,
    data_cad TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (ID_aluno) REFERENCES ALUNOS (ID_aluno) ON DELETE RESTRICT ON UPDATE CASCADE
);

CREATE TABLE ITENS_EMPRESTIMO (
    ID_emprestimo INT NOT NULL,
    ID_livro INT NOT NULL,
    PRIMARY KEY (ID_emprestimo, ID_livro),
    FOREIGN KEY (ID_emprestimo) REFERENCES EMPRESTIMO (ID_emprestimo) ON DELETE CASCADE ON UPDATE CASCADE,
    FOREIGN KEY (ID_livro) REFERENCES LIVROS (ID_livro) ON DELETE RESTRICT ON UPDATE CASCADE
);
drop TABLE LIVROS

INSERT INTO ALUNOS (ID_aluno, nome, matricula, email) 
VALUES 
(1, 'Carlos', '1', 'carlos@gmail.com'), 
(2, 'Jonas', '2', 'Jorge@gmail.com'), 
(3, 'Zoe', '3', 'Zoe@gmail.com');

INSERT INTO LIVROS (ID_livro, titulo, autor, ano_publicacao) 
VALUES
(1, 'Dom Casmurro', 'Machado de Assis', '1899-01-01'),
(2, 'O Alquimista', 'Paulo Coelho', '1988-04-15'),
(3, 'Ensaio sobre a Cegueira', 'José Saramago', '1995-10-02'),
(4, 'Grande Sertão: Veredas', 'João Guimarães Rosa', '1956-05-20'),
(5, 'Capitães da Areia', 'Jorge Amado', '1937-11-12'),
(6, 'Vidas Secas', 'Graciliano Ramos', '1938-03-10'),
(7, 'A Hora da Estrela', 'Clarice Lispector', '1977-10-26'),
(8, 'O Cortiço', 'Aluísio Azevedo', '1890-07-01'),
(9, 'Iracema', 'José de Alencar', '1865-05-01'),
(10, 'Memórias Póstumas de Brás Cubas', 'Machado de Assis', '1881-01-01');

INSERT INTO EMPRESTIMO (ID_emprestimo, ID_aluno, data_emprestimo, data_devolucao) VALUES
-- MÊS 1: JANEIRO
(1, 1, '2026-01-05', '2026-01-20'),
(2, 2, '2026-01-10', '2026-01-25'),
(3, 3, '2026-01-12', '2026-01-27'),
(4, 1, '2026-01-18', '2026-02-02'),
(5, 2, '2026-01-22', '2026-02-06'),

-- MÊS 2: FEVEREIRO
(6, 3, '2026-02-02', '2026-02-17'),
(7, 1, '2026-02-05', '2026-02-20'),
(8, 2, '2026-02-11', '2026-02-26'),
(9, 3, '2026-02-15', '2026-03-02'),
(10, 1, '2026-02-20', '2026-03-07'),

-- MÊS 3: MARÇO
(11, 2, '2026-03-03', '2026-03-18'),
(12, 3, '2026-03-05', '2026-03-20'),
(13, 1, '2026-03-12', '2026-03-27'),
(14, 2, '2026-03-19', '2026-04-03'),
(15, 3, '2026-03-25', '2026-04-09');

INSERT INTO ITENS_EMPRESTIMO (ID_emprestimo, ID_livro) VALUES
-- Livros do Mês 1
(1, 1), -- Empréstimo 1 levou o Livro 1
(2, 3), -- Empréstimo 2 levou o Livro 3
(3, 5), 
(4, 2), 
(5, 7), 

-- Livros do Mês 2
(6, 4),  -- Empréstimo 6 levou o Livro 4
(7, 1),  
(8, 6),  
(9, 9),  
(10, 10),

-- Livros do Mês 3
(11, 8), -- Empréstimo 11 levou o Livro 8
(12, 2), 
(13, 3), 
(14, 5), 
(15, 7); 

SELECT * FROM ALUNOs;


SELECT titulo, autor FROM livros;


SELECT * FROM emprestimo ORDER BY data_emprestimo ASC;
