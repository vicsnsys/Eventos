# Sistema de Eventos Acadêmicos — Dicionário de Dados

> **Projeto Integrador — Banco de Dados Ponta a Ponta**  
> Cenário 4 · Fundamentos de Banco de Dados · Prof. Gustavo Prado · IFTM Campus Uberlândia Centro

Este dicionário descreve as 8 tabelas criadas pelo `01_criacao.sql` no PostgreSQL 17 do Supabase.

## 1 · Tabelas

Os ids são gerados pelo banco (`GENERATED ALWAYS AS IDENTITY`); as tabelas associativas usam a combinação das FKs como chave.

### `participante` — pessoas que se inscrevem nos eventos

| Coluna | Tipo | Nulo | Chave / restrição | Descrição |
|---|---|:-:|---|---|
| `id_participante` | INTEGER identity | não | PK | Identificador do participante |
| `nome` | VARCHAR(120) | não | — | Nome completo |
| `email` | VARCHAR(150) | não | UNIQUE (RN01) | E-mail, único no sistema |
| `telefone` | VARCHAR(20) | sim | — | Telefone de contato |
| `instituicao` | VARCHAR(120) | sim | — | Instituição de origem |

### `evento` — congressos, seminários e semanas acadêmicas

| Coluna | Tipo | Nulo | Chave / restrição | Descrição |
|---|---|:-:|---|---|
| `id_evento` | INTEGER identity | não | PK | Identificador do evento |
| `nome` | VARCHAR(150) | não | — | Nome do evento |
| `tipo` | VARCHAR(30) | não | CHECK: congresso, seminario, semana_academica | Tipo do evento |
| `descricao` | TEXT | sim | — | Descrição livre |
| `data_inicio` | DATE | não | — | Primeiro dia |
| `data_fim` | DATE | não | CHECK `data_fim >= data_inicio` (RN07) | Último dia |
| `local` | VARCHAR(120) | não | — | Local de realização |
| `situacao` | VARCHAR(20) | não | CHECK: planejado, aberto, encerrado, cancelado; DEFAULT planejado | Situação do evento |

### `palestrante` — pessoas que conduzem as atividades

| Coluna | Tipo | Nulo | Chave / restrição | Descrição |
|---|---|:-:|---|---|
| `id_palestrante` | INTEGER identity | não | PK | Identificador do palestrante |
| `nome` | VARCHAR(120) | não | — | Nome completo |
| `email` | VARCHAR(150) | não | UNIQUE | E-mail, único entre palestrantes |
| `area_atuacao` | VARCHAR(100) | sim | — | Área de atuação |
| `minicurriculo` | TEXT | sim | — | Resumo do currículo |

### `atividade` — palestras, minicursos, mesas-redondas e oficinas de um evento

| Coluna | Tipo | Nulo | Chave / restrição | Descrição |
|---|---|:-:|---|---|
| `id_atividade` | INTEGER identity | não | PK | Identificador da atividade |
| `id_evento` | INTEGER | não | FK → evento, ON DELETE CASCADE (RN02) | Evento ao qual pertence |
| `titulo` | VARCHAR(150) | não | — | Título |
| `tipo` | VARCHAR(30) | não | CHECK: palestra, minicurso, mesa_redonda, oficina | Tipo da atividade |
| `data` | DATE | não | — | Dia da atividade |
| `hora_inicio` | TIME | não | — | Horário de início |
| `hora_fim` | TIME | não | CHECK `hora_fim > hora_inicio` (RN08) | Horário de término |
| `local` | VARCHAR(120) | não | — | Sala ou espaço |
| `vagas` | INTEGER | não | CHECK `vagas > 0` (RN11) | Lotação máxima |

### `atividade_palestrante` — associativa do N:N entre atividade e palestrante (RN06)

| Coluna | Tipo | Nulo | Chave / restrição | Descrição |
|---|---|:-:|---|---|
| `id_atividade` | INTEGER | não | PK composta; FK → atividade, ON DELETE CASCADE | Atividade |
| `id_palestrante` | INTEGER | não | PK composta; FK → palestrante, ON DELETE RESTRICT | Palestrante |

### `inscricao` — associativa do N:N entre participante e evento (RN03)

| Coluna | Tipo | Nulo | Chave / restrição | Descrição |
|---|---|:-:|---|---|
| `id_inscricao` | INTEGER identity | não | PK | Identificador da inscrição |
| `id_participante` | INTEGER | não | FK → participante, ON DELETE RESTRICT; UNIQUE com `id_evento` (RN04) | Quem se inscreveu |
| `id_evento` | INTEGER | não | FK → evento, ON DELETE RESTRICT | Em qual evento |
| `data_inscricao` | TIMESTAMP | não | DEFAULT data e hora atuais | Momento da inscrição |
| `situacao` | VARCHAR(20) | não | CHECK: pendente, confirmada, cancelada; DEFAULT pendente (RN05) | Situação da inscrição |

### `inscricao_atividade` — vaga reservada: associativa do N:N entre inscrição e atividade (RF09)

| Coluna | Tipo | Nulo | Chave / restrição | Descrição |
|---|---|:-:|---|---|
| `id_inscricao` | INTEGER | não | PK composta; FK → inscricao, ON DELETE RESTRICT | Inscrição no evento |
| `id_atividade` | INTEGER | não | PK composta; FK → atividade, ON DELETE RESTRICT | Atividade reservada |
| `data_inscricao` | TIMESTAMP | não | DEFAULT data e hora atuais | Momento da reserva |

### `presenca` — comparecimento a uma vaga reservada (1:1 com `inscricao_atividade`)

| Coluna | Tipo | Nulo | Chave / restrição | Descrição |
|---|---|:-:|---|---|
| `id_presenca` | INTEGER identity | não | PK | Identificador da presença |
| `id_inscricao` | INTEGER | não | FK composta → inscricao_atividade (RN09); UNIQUE com `id_atividade` (RN10) | Inscrição de quem compareceu |
| `id_atividade` | INTEGER | não | Parte da FK composta e do UNIQUE | Atividade frequentada |
| `data_hora_registro` | TIMESTAMP | não | DEFAULT data e hora atuais | Momento do registro |

---

## 2 · Restrições de integridade e índices

Além das PK e FK, o banco garante as regras de negócio com **7 CHECK**, **4 UNIQUE**, `NOT NULL` nas colunas obrigatórias, **4 DEFAULT** e **1 trigger**.

| Restrição | Tabela | Tipo | Regra garantida |
|---|---|---|---|
| `participante_email_key` | participante | UNIQUE | RN01: e-mail único |
| `palestrante_email_key` | palestrante | UNIQUE | E-mail único entre palestrantes |
| `uq_inscricao_participante_evento` | inscricao | UNIQUE composto | RN04: uma inscrição por participante em cada evento |
| `uq_presenca_inscricao_atividade` | presenca | UNIQUE composto | RN10: uma presença por vaga |
| `evento_tipo_check` | evento | CHECK | Tipo dentro da lista definida |
| `evento_situacao_check` | evento | CHECK | Situação dentro da lista definida |
| `ck_evento_periodo` | evento | CHECK | RN07: `data_fim >= data_inicio` |
| `atividade_tipo_check` | atividade | CHECK | Tipo dentro da lista definida |
| `ck_atividade_horario` | atividade | CHECK | RN08: `hora_fim > hora_inicio` |
| `ck_atividade_vagas` | atividade | CHECK | RN11: `vagas > 0` |
| `inscricao_situacao_check` | inscricao | CHECK | RN05: pendente, confirmada ou cancelada |
| `fk_presenca_inscricao_atividade` | presenca | FK composta | RN09: presença só para quem reservou vaga na atividade |
| `trg_validar_inscricao_atividade` | inscricao_atividade | Trigger | RN12: inscrição confirmada no evento da atividade; RN11: não passar do número de vagas |

**DEFAULT:** `evento.situacao = planejado`, `inscricao.situacao = pendente` e as datas de registro (`data_inscricao`, `data_hora_registro`) recebem a data e hora atuais.

> **Por que um trigger?** Um `CHECK` só enxerga a própria linha. As regras **RN11** e **RN12** dependem de outras tabelas (a situação da inscrição, o evento da atividade e a contagem de vagas ocupadas), então são verificadas por uma função executada **antes de cada INSERT** em `inscricao_atividade`.

### Índices

O PostgreSQL já cria índices para as PK e os UNIQUE. Os 3 índices abaixo cobrem FKs usadas nas consultas do `03_consultas.sql` que não estão no início de nenhum desses índices.

| Índice | Coluna | Justificativa |
|---|---|---|
| `idx_inscricao_evento` | `inscricao (id_evento)` | Contar e listar os inscritos de cada evento (pergunta 1 dos requisitos). O UNIQUE (`id_participante`, `id_evento`) começa por `id_participante` e não ajuda nessa busca |
| `idx_inscricao_atividade_atividade` | `inscricao_atividade (id_atividade)` | O trigger conta as vagas ocupadas por atividade a cada reserva (RN11). A PK começa por `id_inscricao` |
| `idx_presenca_atividade` | `presenca (id_atividade)` | Contar a participação em cada atividade (pergunta 2 dos requisitos) |

---

## 3 · Comportamento na exclusão de registros

O banco só apaga **em cascata** o que não tem sentido sem o registro principal; tudo que é histórico (inscrições, vagas e presenças) é protegido com **RESTRICT**.

| Ligação | ON DELETE | Efeito ao excluir o registro principal | Motivo |
|---|:-:|---|---|
| evento → atividade | CASCADE | As atividades do evento são apagadas junto | Atividade não existe sem evento (RN02) |
| atividade → atividade_palestrante | CASCADE | Os vínculos com palestrantes são apagados | O vínculo não tem sentido sem a atividade |
| palestrante → atividade_palestrante | RESTRICT | Impede excluir palestrante com atividade | Preserva quem conduziu cada atividade |
| participante → inscricao | RESTRICT | Impede excluir participante com inscrição | Preserva o histórico de inscrições |
| evento → inscricao | RESTRICT | Impede excluir evento com inscritos | Evento com inscritos deve ser cancelado, não apagado |
| inscricao → inscricao_atividade | RESTRICT | Impede excluir inscrição com vaga reservada | A inscrição deve mudar para cancelada |
| atividade → inscricao_atividade | RESTRICT | Impede excluir atividade com vagas reservadas | Preserva quem tinha direito à sala |
| inscricao_atividade → presenca | RESTRICT | Impede excluir vaga com presença registrada | Presença é base para a frequência |

**Na prática:** um evento só pode ser excluído enquanto não tiver inscritos, e aí suas atividades e os vínculos com palestrantes saem junto. Depois que há inscrições, a forma correta de encerrar um evento é mudar a situação para `cancelado`. Os testes **T13** e **T14** do `04_testes.sql` demonstram os dois casos.

