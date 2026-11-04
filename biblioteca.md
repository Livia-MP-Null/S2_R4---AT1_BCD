
```mermaid
erDiagram
    ALUNOS {
        INT ID_aluno PK "UNIQUE AUTOINCREMENT"
        VARCHAR nome "NOT NULL"
        VARCHAR matricula "UNIQUE NOT NULL"
        VARCHAR email "NULL"
        TIMESTAMP data_cad "NOT NULL DEFAULT CURRENT_TIMESTAMP"
    }

    LIVROS {
        INT ID_livro PK "UNIQUE AUTOINCREMENT"
        VARCHAR titulo "NOT NULL"
        VARCHAR autor "NOT NULL"
        DATE ano_publicacao "NOT NULL"
        TIMESTAMP data_cad "NOT NULL DEFAULT CURRENT_TIMESTAMP"
    }

    EMPRESTIMO {
        INT ID_emprestimo PK "UNIQUE AUTOINCREMENT"
        INT ID_aluno FK "NOT NULL"
        DATE data_emprestimo "NOT NULL"
        DATE data_devolucao "NULL"
        TIMESTAMP data_cad "NOT NULL DEFAULT CURRENT_TIMESTAMP"
    }

    ITENS_EMPRESTIMO {
        INT ID_emprestimo FK "NOT NULL"
        INT ID_livro FK "NOT NULL"
    }

    ALUNOS ||--|{ EMPRESTIMO : "faz"
    EMPRESTIMO ||--|{ ITENS_EMPRESTIMO : "contem"
    LIVROS ||--|{ ITENS_EMPRESTIMO : "é incluído em"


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