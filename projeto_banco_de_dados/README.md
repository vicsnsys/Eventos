# Sistema de Eventos Acadêmicos

> **Projeto Integrador — Banco de Dados Ponta a Ponta**  
> Cenário 4 · Fundamentos de Banco de Dados · Prof. Gustavo Prado · IFTM Campus Uberlândia Centro

Banco de dados relacional que centraliza **eventos, atividades, inscrições, vagas e presenças** de uma instituição de ensino. Ele substitui as planilhas de inscrição e as listas de presença em papel, aplica as regras de negócio pelo próprio banco e responde às perguntas da coordenação por consultas SQL.

## Integrantes

- Alfredo Vicente
- Felipe Nogueira
- Gabriel Soares
- Lorrane Yamada
- Victor Hugo

## Tecnologias

- **PostgreSQL 17**, no **Supabase**
- **DrawDB**, para o Diagrama Entidade-Relacionamento

## Estrutura do projeto

```
projeto_banco_de_dados/
├── README.md
├── documentacao/
│   ├── requisitos.pdf
│   ├── regras_de_negocio.pdf
│   ├── der.pdf
│   ├── modelo_relacional.pdf
│   └── dicionario_de_dados.pdf
├── sql/
│   ├── 01_criacao.sql
│   ├── 02_populacao.sql
│   ├── 03_consultas.sql
│   └── 04_testes.sql
└── evidencias/
    └── capturas_de_tela/
```

| Pasta | Conteúdo |
|---|---|
| `documentacao/` | Requisitos, regras de negócio, DER, modelo relacional e dicionário de dados, em PDF (com o `.md` de origem ao lado) |
| `sql/` | Os quatro scripts do banco, na ordem em que devem ser executados |
| `evidencias/capturas_de_tela/` | Prints da criação, da população, das consultas e dos testes no Supabase |

## Como executar

Os scripts devem ser executados **nesta ordem**, no SQL Editor do Supabase ou em qualquer PostgreSQL 15 ou superior:

| Ordem | Script | O que faz |
|:-:|---|---|
| 1 | `sql/01_criacao.sql` | Cria as 8 tabelas, as chaves, as restrições, o trigger de vagas e os índices |
| 2 | `sql/02_populacao.sql` | Insere 159 registros nas 8 tabelas. Deve ser executado **uma única vez** |
| 3 | `sql/03_consultas.sql` | 12 consultas SQL, cada uma com seu enunciado. Só leem o banco |
| 4 | `sql/04_testes.sql` | Testes de INSERT, UPDATE e DELETE e 14 testes de integridade. Cada teste fica entre `BEGIN` e `ROLLBACK`, então nenhum altera os dados |

Para conferir a população, a contagem esperada é: 20 participantes, 5 eventos, 12 atividades, 7 palestrantes, 31 inscrições, 42 vagas reservadas e 28 presenças.

## O banco em resumo

| Tabela | Papel |
|---|---|
| `participante` | Pessoas que se inscrevem nos eventos |
| `evento` | Congressos, seminários e semanas acadêmicas |
| `atividade` | Palestras, minicursos, mesas-redondas e oficinas de um evento, com número de vagas |
| `palestrante` | Quem conduz as atividades |
| `atividade_palestrante` | Associativa do N:N entre atividade e palestrante |
| `inscricao` | Associativa do N:N entre participante e evento, com a situação da inscrição |
| `inscricao_atividade` | A vaga reservada em uma atividade, que evita a superlotação |
| `presenca` | Comparecimento a uma vaga reservada (1:1) |

As 12 regras de negócio são garantidas por `UNIQUE`, `CHECK`, `NOT NULL`, chaves estrangeiras e um trigger, que verifica o limite de vagas e a inscrição confirmada antes de cada reserva. O detalhamento está em `documentacao/regras_de_negocio.pdf`.

---

<p align="center">
  <sub>Projeto Integrador · Fundamentos de Banco de Dados · Prof. Gustavo Prado · Instituto Federal do Triângulo Mineiro</sub>
</p>
