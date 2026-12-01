# Sistema de Eventos Acadêmicos

Projeto Integrador da disciplina **Fundamentos de Banco de Dados** — **Cenário 4: Sistema de Eventos Acadêmicos**, desenvolvido para centralizar o gerenciamento de eventos, atividades, inscrições, reservas de vagas e controle de presença do **Instituto Federal do Triângulo Mineiro (IFTM — Campus Uberlândia Centro)**.

---

## Finalidade do Projeto

O banco de dados substitui o controle manual feito em planilhas e listas de papel por uma base relacional única em PostgreSQL (hospedada no Supabase). A solução elimina dados duplicados, controla a lotação das salas por meio de reservas de vagas, valida regras de negócio diretamente no banco (chaves, `CHECK`, `UNIQUE`, `FOREIGN KEY` e `TRIGGER`) e responde às perguntas gerenciais da coordenação por meio de consultas SQL.

---

## Estrutura de Pastas

```text
projeto_banco_de_dados/
├── README.md
├── documentacao/
│   ├── requisitos.pdf
│   ├── requisitos.md
│   ├── regras_de_negocio.pdf
│   ├── regras_de_negocio.md
│   ├── der.pdf
│   ├── der.md
│   ├── modelo_relacional.pdf
│   ├── modelo_relacional.md
│   ├── dicionario_de_dados.pdf
│   └── dicionario_de_dados.md
├── sql/
│   ├── 01_criacao.sql
│   ├── 02_populacao.sql
│   ├── 03_consultas.sql
│   └── 04_testes.sql
└── evidencias/
    └── capturas_de_tela/
```

---

## Ordem de Execução dos Scripts SQL

Os scripts da pasta `sql/` devem ser executados no **SQL Editor** do Supabase (PostgreSQL 17) exatamente nesta ordem:

1. **`sql/01_criacao.sql`** — Cria as 8 tabelas (`participante`, `evento`, `palestrante`, `atividade`, `atividade_palestrante`, `inscricao`, `inscricao_atividade` e `presenca`), chaves primárias e estrangeiras, restrições `CHECK`, `UNIQUE`, `NOT NULL`, `DEFAULT`, a função e o trigger `trg_validar_inscricao_atividade`, além dos 3 índices de desempenho. Executar uma única vez.
2. **`sql/02_populacao.sql`** — Popula todas as 8 tabelas respeitando a ordem das chaves estrangeiras (159 registros no total, incluindo eventos em todas as situações, inscrições pendentes/confirmadas/canceladas, atividade lotada, participante sem inscrição e palestrante sem atividade). Executar uma única vez.
3. **`sql/03_consultas.sql`** — Executa as 12 consultas analíticas e operacionais (filtros `WHERE`, `AND`/`OR`, `IS NULL`, `JOIN`, `LEFT JOIN`, agregações com `COUNT`/`GROUP BY`/`HAVING`, subconsultas e consultas de negócio). Somente leitura (`SELECT`).
4. **`sql/04_testes.sql`** — Executa os testes de manipulação (`INSERT`, `UPDATE`, `DELETE`) e os 14 testes de integridade (`T01` a `T14`). Cada bloco deve ser executado integralmente de `BEGIN` até `ROLLBACK`, garantindo que nenhum dado de teste permaneça gravado na base.

---

## Ferramentas Utilizadas

| Ferramenta | Finalidade |
|---|---|
| **PostgreSQL 17 (Supabase)** | SGBD relacional, hospedagem na nuvem, SQL Editor e Table Editor (projeto `eventos-academicos`) |
| **DrawDB** | Modelagem conceitual e lógica (Diagrama Entidade-Relacionamento) |
| **Git e GitHub** | Versionamento dos scripts SQL, documentação e evidências |
| **Markdown / PDF** | Elaboração e exportação da documentação técnica |

---

## Integrantes

- **Alfredo Vicente**
- **Felipe Nogueira**
- **Gabriel Soares**
- **Lorrane Yamada**
- **Victor Hugo**

**Disciplina:** Fundamentos de Banco de Dados · **Professor:** Gustavo Prado · **Instituição:** IFTM — Campus Uberlândia Centro (2026)
