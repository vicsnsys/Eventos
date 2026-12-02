# Sistema de Eventos Acadêmicos — Requisitos

> **Projeto Integrador — Banco de Dados Ponta a Ponta**  
> Cenário 4 · Fundamentos de Banco de Dados · Prof. Gustavo Prado · IFTM Campus Uberlândia Centro

## 1 · Identificação

| Campo | Informação |
|---|---|
| **Disciplina** | Fundamentos de Banco de Dados |
| **Professor** | Gustavo Prado |
| **Cenário** | Cenário 4 — Sistema de Eventos Acadêmicos |
| **Integrantes** | Alfredo Vicente, Felipe Nogueira, Gabriel Soares, Lorrane Yamada, Victor Hugo |
| **Tecnologias** | PostgreSQL no Supabase; DrawDB para o DER |

## 2 · Descrição do problema

O Instituto Federal do Triângulo Mineiro (IFTM) promove congressos, seminários e semanas acadêmicas ao longo do ano. Cada evento reúne atividades, como palestras, minicursos, mesas-redondas e oficinas, conduzidas por um ou mais palestrantes.

Hoje, cada coordenação controla as inscrições em **planilhas** e a presença em **listas de papel**. Isso gera quatro problemas:

| Problema | Descrição |
|---|---|
| **Dados duplicados e inconsistentes** | O mesmo participante aparece com informações diferentes em cada planilha. |
| **Controle frágil de presença** | É difícil confirmar se quem assinou a lista estava inscrito. |
| **Relatórios lentos** | Calcular frequência e contar participantes exige conferência manual. |
| **Superlotação** | O aluno acha que, por estar inscrito no evento, pode entrar em qualquer sala. |

## 3 · Solução proposta

Um banco de dados relacional que registra participantes, palestrantes, eventos, atividades, inscrições, vagas reservadas e presenças em um só lugar, aplica as regras de inscrição e presença pelo próprio banco e responde às perguntas da coordenação por consultas SQL.

## 4 · Requisitos funcionais

| Código | Requisito |
|:-:|---|
| **RF01** | Cadastrar, consultar e atualizar **participantes**. |
| **RF02** | Cadastrar **eventos** com nome, tipo, período, local e situação. |
| **RF03** | Cadastrar as **atividades** de cada evento, com tipo, data, horário, local e número de vagas. |
| **RF04** | Cadastrar **palestrantes** e vinculá-los às atividades. |
| **RF05** | Registrar a **inscrição** de um participante em um evento. |
| **RF06** | Alterar a **situação** de uma inscrição. |
| **RF07** | Registrar a **presença** de um participante em uma atividade. |
| **RF08** | Consultar **relatórios** de inscritos por evento, participação por atividade e frequência dos participantes. |
| **RF09** | Inscrever um participante, já inscrito no evento, nas **atividades** que deseja frequentar (reserva de vaga). |

## 5 · Perguntas que o banco responde

1. Quantos participantes estão inscritos em cada evento?
2. Quais atividades possuem maior participação?
3. Quais participantes atingiram determinada frequência em um evento?
4. Quais inscrições estão pendentes ou canceladas em cada evento?
5. Quais palestrantes conduziram mais atividades?

As regras de negócio estão em `regras_de_negocio.pdf`, e o modelo de dados em `der.pdf`, `modelo_relacional.pdf` e `dicionario_de_dados.pdf`.
