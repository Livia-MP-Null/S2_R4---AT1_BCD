
```mermaid
erDiagram
    alunos {
        INT id_aluno PK "AUTO_INCREMENT"
        VARCHAR nome "VARCHAR(100) NOT NULL"
        VARCHAR matricula "VARCHAR(20) UNIQUE NOT NULL"
        VARCHAR email "VARCHAR(150) NULL"
        TIMESTAMP data_cad "DEFAULT CURRENT_TIMESTAMP"
    }

    livros {
        INT id_livro PK "AUTO_INCREMENT"
        VARCHAR titulo "VARCHAR(150) NOT NULL"
        VARCHAR autor "VARCHAR(100) NOT NULL"
        YEAR ano_publicacao "NOT NULL"
        TIMESTAMP data_cad "DEFAULT CURRENT_TIMESTAMP"
    }

    emprestimos {
        INT id_emprestimo PK "AUTO_INCREMENT"
        INT id_aluno FK "NOT NULL"
        DATE data_emprestimo "NOT NULL"
        DATE data_devolucao "NULL"
        TIMESTAMP data_cad "DEFAULT CURRENT_TIMESTAMP"
    }

    itens_emprestimo {
        INT id_emprestimo PK,FK "NOT NULL"
        INT id_livro PK,FK "NOT NULL"
    }

    alunos ||--o{ emprestimos : "realiza"
    emprestimos ||--|{ itens_emprestimo : "contem"
    livros ||--o{ itens_emprestimo : "incluido em"


```
#  Dicionário de Dados (Estrutura das Tabelas)

## 1. Tabela: ALUNOS
* **ID_aluno** (INT): Chave Primária [PK], Único, Auto-incremento.
* **nome** (VARCHAR): Não Nulo.
* **matricula** (VARCHAR): Único, Não Nulo.
* **email** (VARCHAR): Nulo (Opcional).
* **data_cad** (TIMESTAMP): Não Nulo, Valor padrão: Data/Hora atual.

## 2. Tabela: EMPRESTIMO
* **ID_emprestimo** (INT): Chave Primária [PK], Único, Auto-incremento.
* **ID_aluno** (INT): Chave Estrangeira [FK] (Referencia ALUNOS.ID_aluno), Não Nulo.
* **data_emprestimo** (DATE): Não Nulo.
* **data_devolucao** (DATE): Nulo (Preenchido apenas no retorno do livro).
* **data_cad** (TIMESTAMP): Não Nulo, Valor padrão: Data/Hora atual.

## 3. Tabela: ITENS_EMPRESTIMO
* **ID_emprestimo** (INT): Chave Primária Composta [PK], Chave Estrangeira [FK] (Referencia EMPRESTIMO.ID_emprestimo).
* **ID_livro** (INT): Chave Primária Composta [PK], Chave Estrangeira [FK] (Referencia LIVROS.ID_livro).

## 4. Tabela: LIVROS
* **ID_livro** (INT): Chave Primária [PK], Único, Auto-incremento.
* **titulo** (VARCHAR): Não Nulo.
* **autor** (VARCHAR): Não Nulo.
* **ano_publicacao** (DATE): Não Nulo.
* **data_cad** (TIMESTAMP): Não Nulo, Valor padrão: Data/Hora atual.
