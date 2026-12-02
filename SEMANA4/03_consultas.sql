-- 03_consultas.sql

--Alfredo Vicente : consultas 1 a 6

-- 1. SELECT com WHERE e OR: eventos abertos ou planejados, ordenados pela data de início.
SELECT nome, tipo, data_inicio, situacao
FROM evento
WHERE situacao = 'aberto' OR situacao = 'planejado'
ORDER BY data_inicio;

-- 2. AND e OR com parênteses: minicursos ou oficinas com mais de 20 vagas.
SELECT titulo, tipo, vagas
FROM atividade
WHERE (tipo = 'minicurso' OR tipo = 'oficina')
  AND vagas > 20
ORDER BY vagas DESC;

-- 3. IS NULL, ORDER BY e LIMIT: participantes sem telefone cadastrado, em ordem alfabética.
SELECT nome, email, instituicao
FROM participante
WHERE telefone IS NULL
ORDER BY nome
LIMIT 10;

-- 4. JOIN com três tabelas: participantes com inscrição confirmada em cada evento.
SELECT pa.nome AS participante, e.nome AS evento, i.situacao
FROM inscricao i
JOIN participante pa ON pa.id_participante = i.id_participante
JOIN evento e ON e.id_evento = i.id_evento
WHERE i.situacao = 'confirmada'
ORDER BY e.nome, pa.nome
LIMIT 10;

-- 5. JOIN: atividades com o nome do evento e os palestrantes que as conduzem.
SELECT a.titulo AS atividade, e.nome AS evento, p.nome AS palestrante
FROM atividade a
JOIN evento e ON e.id_evento = a.id_evento
JOIN atividade_palestrante ap ON ap.id_atividade = a.id_atividade
JOIN palestrante p ON p.id_palestrante = ap.id_palestrante
ORDER BY e.nome, a.titulo;

-- 6. LEFT JOIN: todos os palestrantes e suas atividades; quem não conduz nenhuma aparece com NULL.
SELECT p.nome AS palestrante, a.titulo AS atividade
FROM palestrante p
LEFT JOIN atividade_palestrante ap ON ap.id_palestrante = p.id_palestrante
LEFT JOIN atividade a ON a.id_atividade = ap.id_atividade
ORDER BY p.nome, a.titulo;


-- Victor: consultas 7 a 12

-- 7. COUNT e GROUP BY: total de inscritos por evento (inclui eventos sem inscritos, com zero).
SELECT e.nome AS evento, COUNT(i.id_inscricao) AS total_inscritos
FROM evento e
LEFT JOIN inscricao i ON i.id_evento = e.id_evento
GROUP BY e.id_evento, e.nome
ORDER BY total_inscritos DESC;

-- 8. GROUP BY com HAVING: eventos com pelo menos 3 inscrições confirmadas.
SELECT e.nome AS evento, COUNT(*) AS inscricoes_confirmadas
FROM evento e
JOIN inscricao i ON i.id_evento = e.id_evento
WHERE i.situacao = 'confirmada'
GROUP BY e.id_evento, e.nome
HAVING COUNT(*) >= 3
ORDER BY inscricoes_confirmadas DESC;

-- 9. Subconsulta escalar: atividades com mais vagas que a média.
SELECT titulo, vagas
FROM atividade
WHERE vagas > (SELECT AVG(vagas) FROM atividade)
ORDER BY vagas DESC;

-- 10. Subconsulta com NOT EXISTS: participantes que nunca se inscreveram em nenhum evento.
SELECT pa.id_participante, pa.nome
FROM participante pa
WHERE NOT EXISTS (
    SELECT 1
    FROM inscricao i
    WHERE i.id_participante = pa.id_participante
)
ORDER BY pa.nome;

-- 11. De negócio: frequência por atividade, comparando vagas reservadas com presenças registradas.
SELECT a.titulo AS atividade,
       COALESCE(r.reservas, 0)  AS vagas_reservadas,
       COALESCE(p.presencas, 0) AS presencas
FROM atividade a
LEFT JOIN (
    SELECT id_atividade, COUNT(*) AS reservas
    FROM inscricao_atividade
    GROUP BY id_atividade
) r ON r.id_atividade = a.id_atividade
LEFT JOIN (
    SELECT id_atividade, COUNT(*) AS presencas
    FROM presenca
    GROUP BY id_atividade
) p ON p.id_atividade = a.id_atividade
ORDER BY a.titulo;

-- 12. De negócio: vagas restantes por atividade (vagas menos reservas), mostrando quais estão lotadas.
SELECT a.titulo AS atividade,
       a.vagas,
       COUNT(ia.id_atividade) AS reservas,
       a.vagas - COUNT(ia.id_atividade) AS vagas_restantes,
       CASE WHEN a.vagas - COUNT(ia.id_atividade) <= 0 THEN 'lotada'
            ELSE 'disponível'
       END AS situacao
FROM atividade a
LEFT JOIN inscricao_atividade ia ON ia.id_atividade = a.id_atividade
GROUP BY a.id_atividade, a.titulo, a.vagas
ORDER BY vagas_restantes ASC;
