# Sistema de Eventos Acadêmicos — DER

> **Projeto Integrador — Banco de Dados Ponta a Ponta**  
> Cenário 4 · Fundamentos de Banco de Dados · Prof. Gustavo Prado · IFTM Campus Uberlândia Centro

O Diagrama Entidade-Relacionamento foi feito no **DrawDB** e tem **8 tabelas**: quatro entidades principais (`participante`, `evento`, `atividade` e `palestrante`), três tabelas associativas que resolvem os relacionamentos N:N (`inscricao`, `atividade_palestrante` e `inscricao_atividade`) e `presenca`, ligada 1:1 à vaga reservada.

![DER do Sistema de Eventos Acadêmicos](der.png)

## Cardinalidades e obrigatoriedades

Cada relacionamento é lido nos dois sentidos. O par **(mínimo, máximo)** indica quantas vezes cada lado participa.

| Relacionamento | Cardinalidade | Leitura |
|---|---|---|
| **Evento — Atividade** | 1:N — Evento (1,1) : Atividade (0,N) | Toda atividade pertence a exatamente um evento; um evento pode ainda não ter atividades (RN02) |
| **Participante — Inscrição** | 1:N — Participante (1,1) : Inscrição (0,N) | Toda inscrição é de um participante; um participante pode ter várias inscrições (RN03) |
| **Evento — Inscrição** | 1:N — Evento (1,1) : Inscrição (0,N) | Toda inscrição é em um evento; um evento pode receber várias (RN03) |
| **Atividade — Atividade_Palestrante** | 1:N — Atividade (1,1) : Atividade_Palestrante (0,N) | Uma atividade pode ter vários palestrantes (RN06) |
| **Palestrante — Atividade_Palestrante** | 1:N — Palestrante (1,1) : Atividade_Palestrante (0,N) | Um palestrante pode atuar em várias atividades (RN06) |
| **Inscrição — Inscricao_Atividade** | 1:N — Inscrição (1,1) : Inscricao_Atividade (0,N) | Um inscrito no evento pode reservar vaga em várias atividades (RF09) |
| **Atividade — Inscricao_Atividade** | 1:N — Atividade (1,1) : Inscricao_Atividade (0,N) | Uma atividade recebe reservas até o limite de vagas (RN11) |
| **Inscricao_Atividade — Presença** | 1:1 — Inscricao_Atividade (1,1) : Presença (0,1) | Cada vaga reservada gera no máximo uma presença (RN09 e RN10) |

O mínimo **(1,1)** do lado "um" vira chave estrangeira com `NOT NULL`. O mínimo **0** do lado "muitos" significa que o registro pode existir sem filhos.

## A solução para a superlotação

O modelo inicial só tinha a inscrição no evento, e por isso não impedia a superlotação das salas. A tabela `inscricao_atividade` representa a **vaga reservada** em uma atividade. Ela só aceita quem tem inscrição confirmada no evento, respeita o número de vagas da atividade e é a única origem possível de uma presença.
