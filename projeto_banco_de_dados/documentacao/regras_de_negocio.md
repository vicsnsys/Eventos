# Sistema de Eventos Acadêmicos — Regras de Negócio

> **Projeto Integrador — Banco de Dados Ponta a Ponta**  
> Cenário 4 · Fundamentos de Banco de Dados · Prof. Gustavo Prado · IFTM Campus Uberlândia Centro

O sistema tem **12 regras de negócio**. Todas são garantidas pelo próprio banco de dados, e não só pela aplicação: uma operação que viole uma regra é recusada pelo PostgreSQL. A última coluna indica o teste do `04_testes.sql` que comprova cada regra.

## 1 · Unicidade

| Código | Regra | Como o banco garante | Teste |
|:-:|---|---|:-:|
| **RN01** | Todo participante tem **e-mail único** no sistema. | `UNIQUE` em `participante.email` | T01 |
| **RN04** | Um participante só pode ter **uma inscrição em cada evento**. | `UNIQUE (id_participante, id_evento)` em `inscricao` | T07 |
| **RN10** | Um participante só pode ter **um registro de presença em cada atividade**. | `UNIQUE (id_inscricao, id_atividade)` em `presenca` | T12 |

## 2 · Relacionamentos

| Código | Regra | Como o banco garante | Teste |
|:-:|---|---|:-:|
| **RN02** | Um evento pode ter várias atividades, mas cada atividade pertence a **um único evento**. | FK `atividade.id_evento` `NOT NULL`, com `ON DELETE CASCADE` | T06, T14 |
| **RN03** | Um participante pode se inscrever em vários eventos, e um evento recebe vários participantes. | Tabela associativa `inscricao` | — |
| **RN06** | Uma atividade pode ter vários palestrantes, e um palestrante pode atuar em várias atividades. | Tabela associativa `atividade_palestrante`, com PK composta | T14 |

## 3 · Validações de valores

| Código | Regra | Como o banco garante | Teste |
|:-:|---|---|:-:|
| **RN05** | Toda inscrição tem uma situação: `pendente`, `confirmada` ou `cancelada`. | `CHECK` com a lista de valores e `DEFAULT 'pendente'` | T08 |
| **RN07** | A data de término de um evento **não pode ser anterior** à data de início. | `CHECK (data_fim >= data_inicio)` | T03 |
| **RN08** | O horário de término de uma atividade deve ser **posterior** ao de início. | `CHECK (hora_fim > hora_inicio)` | T05 |

## 4 · Vagas e presença

| Código | Regra | Como o banco garante | Teste |
|:-:|---|---|:-:|
| **RN09** | A presença só pode ser registrada para participante **inscrito naquela atividade** (com vaga reservada). | FK composta `presenca (id_inscricao, id_atividade)` → `inscricao_atividade` | T11 |
| **RN11** | Cada atividade tem um número de vagas, e as reservas **não podem ultrapassar** esse número. | `CHECK (vagas > 0)` e trigger `trg_validar_inscricao_atividade` | T10 |
| **RN12** | O participante só pode reservar vaga em atividades do evento em que tem **inscrição confirmada**. | Trigger `trg_validar_inscricao_atividade` | T09 |

## 5 · Por que um trigger

Um `CHECK` só enxerga a própria linha. As regras **RN11** e **RN12** dependem de outras tabelas: a situação da inscrição, o evento da atividade e a contagem de vagas já ocupadas. Por isso, a função `validar_inscricao_atividade()` é executada **antes de cada INSERT** em `inscricao_atividade` e recusa a reserva quando a inscrição não está confirmada no evento da atividade ou quando a atividade está lotada.

## 6 · Exclusão de registros

| Situação | Comportamento | Teste |
|---|---|:-:|
| Excluir evento **sem** inscritos | As atividades e os vínculos com palestrantes são apagados em cascata | T14 |
| Excluir evento **com** inscritos | Recusado (`ON DELETE RESTRICT`); o evento deve ser cancelado | T13 |
| Excluir participante, inscrição, vaga ou presença com registros ligados | Recusado (`ON DELETE RESTRICT`), para preservar o histórico | — |
