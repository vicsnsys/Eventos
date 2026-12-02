# Sistema de Eventos Acadêmicos — Modelo Relacional

> **Projeto Integrador — Banco de Dados Ponta a Ponta**  
> Cenário 4 · Fundamentos de Banco de Dados · Prof. Gustavo Prado · IFTM Campus Uberlândia Centro

## 1 · Esquema relacional

O esquema tem **8 tabelas**. Toda tabela tem chave primária, e as ligações são feitas por chaves estrangeiras.

| Tabela | Colunas |
|---|---|
| **participante** | `id_participante` PK · `nome` · `email` (único) · `telefone` · `instituicao` |
| **evento** | `id_evento` PK · `nome` · `tipo` · `descricao` · `data_inicio` · `data_fim` · `local` · `situacao` |
| **palestrante** | `id_palestrante` PK · `nome` · `email` (único) · `area_atuacao` · `minicurriculo` |
| **atividade** | `id_atividade` PK · `id_evento` FK → evento · `titulo` · `tipo` · `data` · `hora_inicio` · `hora_fim` · `local` · `vagas` |
| **atividade_palestrante** | `id_atividade` PK/FK → atividade · `id_palestrante` PK/FK → palestrante |
| **inscricao** | `id_inscricao` PK · `id_participante` FK → participante · `id_evento` FK → evento · `data_inscricao` · `situacao` · (`id_participante`, `id_evento`) único |
| **inscricao_atividade** | `id_inscricao` PK/FK → inscricao · `id_atividade` PK/FK → atividade · `data_inscricao` |
| **presenca** | `id_presenca` PK · (`id_inscricao`, `id_atividade`) FK → inscricao_atividade, único · `data_hora_registro` |

**Domínios gravados no banco:**

- `evento.tipo` ∈ { `congresso`, `seminario`, `semana_academica` }
- `evento.situacao` ∈ { `planejado`, `aberto`, `encerrado`, `cancelado` }
- `atividade.tipo` ∈ { `palestra`, `minicurso`, `mesa_redonda`, `oficina` }
- `inscricao.situacao` ∈ { `pendente`, `confirmada`, `cancelada` }

## 2 · Resolução dos relacionamentos N:N

Um relacionamento N:N não pode ser implementado com uma chave estrangeira simples. Cada um dos três N:N do modelo conceitual virou uma **tabela associativa** com uma FK para cada lado, e o N:N original virou dois relacionamentos 1:N.

| N:N conceitual | Tabela associativa | Chave | Atributos da ligação |
|---|---|---|---|
| Participante (0,N) : Evento (0,N) | `inscricao` | `id_inscricao` + UNIQUE (`id_participante`, `id_evento`) | `data_inscricao`, `situacao` |
| Atividade (0,N) : Palestrante (0,N) | `atividade_palestrante` | PK composta (`id_atividade`, `id_palestrante`) | nenhum |
| Inscrição (0,N) : Atividade (0,N) | `inscricao_atividade` | PK composta (`id_inscricao`, `id_atividade`) | `data_inscricao` |

- **`inscricao`** tem id próprio porque é referenciada por `inscricao_atividade` e tem atributos próprios. O `UNIQUE` no par garante a RN04.
- **`atividade_palestrante`** usa PK composta, que já impede repetir o mesmo palestrante na mesma atividade.
- **`inscricao_atividade`** liga a atividade à **inscrição**, e não ao participante, para que só quem está inscrito no evento possa reservar vaga.

A presença não é um quarto N:N: ela aponta para uma vaga de `inscricao_atividade`, em relação 1:1. Por isso, a FK de `presenca` é **composta**.

## 3 · Normalização até a 3ª Forma Normal

| Forma normal | Exigência | Como o modelo atende |
|:-:|---|---|
| **1FN** | Valores atômicos, sem listas nem grupos repetidos | Os palestrantes de uma atividade não ficam numa lista dentro de `atividade`: cada par vira uma linha de `atividade_palestrante`. O mesmo vale para inscrições e vagas |
| **2FN** | Nenhum atributo depende só de parte de uma chave composta | Só as associativas têm PK composta. `atividade_palestrante` não tem outros atributos; em `inscricao_atividade`, `data_inscricao` depende do par inteiro |
| **3FN** | Nenhum atributo depende de outro atributo não chave | `atividade` guarda `id_evento`, e não o nome do evento; `inscricao` guarda `id_participante`, e não nome ou e-mail |

**Decisões que evitaram anomalias:**

- **Dados do participante num só lugar:** nome e e-mail ficam apenas em `participante`.
- **Presença sem `id_participante` e `id_evento`:** esses dados já são alcançados pela inscrição; repeti-los criaria uma dependência transitiva.
- **Vagas ocupadas não são armazenadas:** são calculadas contando as linhas de `inscricao_atividade`, para não haver um dado derivado desatualizado.
- **Local como texto:** os requisitos não pedem dados das salas, então uma tabela Local não eliminaria nenhuma anomalia.
