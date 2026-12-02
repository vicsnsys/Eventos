-- Projeto Integrador - Sistema de Eventos Acadêmicos
-- População do banco - Semana 4

INSERT INTO participante (nome, email, telefone, instituicao) VALUES
('Ana Clara Souza',        'ana.souza@email.com',        '(34) 99101-2001', 'IFTM'),
('Bruno Henrique Lima',    'bruno.lima@email.com',       '(34) 99101-2002', 'IFTM'),
('Camila Ferreira',        'camila.ferreira@email.com',  NULL,              'IFTM'),
('Diego Martins',          'diego.martins@email.com',    '(34) 99101-2004', 'UFU'),
('Eduarda Rocha',          'eduarda.rocha@email.com',    '(34) 99101-2005', 'IFTM'),
('Felipe Araújo',          'felipe.araujo@email.com',    NULL,              'UNITRI'),
('Gabriela Nunes',         'gabriela.nunes@email.com',   '(34) 99101-2007', 'IFTM'),
('Henrique Castro',        'henrique.castro@email.com',  '(34) 99101-2008', 'UFU'),
('Isabela Moreira',        'isabela.moreira@email.com',  '(34) 99101-2009', 'IFTM'),
('João Pedro Alves',       'joao.alves@email.com',       NULL,              'IFTM'),
('Karina Duarte',          'karina.duarte@email.com',    '(34) 99101-2011', 'UFU'),
('Leonardo Pires',         'leonardo.pires@email.com',   '(34) 99101-2012', 'UNITRI'),
('Mariana Teixeira',       'mariana.teixeira@email.com', '(34) 99101-2013', 'UFU'),
('Natália Gomes',          'natalia.gomes@email.com',    NULL,              NULL),
('Otávio Ribeiro',         'otavio.ribeiro@email.com',   '(34) 99101-2015', 'IFTM'),
('Paula Cardoso',          'paula.cardoso@email.com',    '(34) 99101-2016', 'UFU'),
('Rafael Monteiro',        'rafael.monteiro@email.com',  '(34) 99101-2017', 'IFTM'),
('Sabrina Lopes',          'sabrina.lopes@email.com',    '(34) 99101-2018', 'IFTM'),
('Thiago Barbosa',         'thiago.barbosa@email.com',   '(34) 99101-2019', 'UNITRI'),
('Vanessa Oliveira',       'vanessa.oliveira@email.com', '(34) 99101-2020', 'IFTM');

INSERT INTO evento (nome, tipo, descricao, data_inicio, data_fim, local, situacao) VALUES
('Semana Acadêmica de Sistemas para Internet 2026', 'semana_academica',
 'Palestras, minicursos e oficinas para os alunos do curso.',
 '2026-05-18', '2026-05-22', 'IFTM Campus Uberlândia Centro', 'encerrado'),
('Congresso de Tecnologia e Inovação do Triângulo', 'congresso',
 'Congresso regional sobre tecnologia, educação e empreendedorismo.',
 '2026-09-14', '2026-09-16', 'Centro de Convenções de Uberlândia', 'encerrado'),
('Seminário de Banco de Dados', 'seminario',
 'Modelagem de dados e prática com PostgreSQL.',
 '2026-12-03', '2026-12-03', 'Auditório do IFTM', 'aberto'),
('Seminário de Segurança da Informação', 'seminario',
 'Evento cancelado por indisponibilidade do auditório.',
 '2026-12-10', '2026-12-10', 'Auditório do IFTM', 'cancelado'),
('Semana Acadêmica de Computação 2027', 'semana_academica',
 NULL,
 '2027-03-15', '2027-03-19', 'IFTM Campus Uberlândia Centro', 'planejado');

INSERT INTO palestrante (nome, email, area_atuacao, minicurriculo) VALUES
('Ana Paula Ribeiro', 'anapaula.ribeiro@email.com', 'Desenvolvimento Web',
 'Desenvolvedora full stack com 10 anos de experiência.'),
('Carlos Mendes',     'carlos.mendes@email.com',    'DevOps',
 'Engenheiro de software e instrutor de Git.'),
('Juliana Prado',     'juliana.prado@email.com',    'Front-end e Acessibilidade',
 'Designer de interfaces e consultora de acessibilidade digital.'),
('Roberto Almeida',   'roberto.almeida@email.com',  'Inteligência Artificial',
 'Professor e pesquisador em aprendizado de máquina.'),
('Fernanda Costa',    'fernanda.costa@email.com',   'Banco de Dados',
 'Administradora de banco de dados e professora de SQL.'),
('Marcos Teixeira',   'marcos.teixeira@email.com',  'Segurança da Informação',
 'Analista de segurança e especialista em testes de invasão.'),
('Lucas Martins',     'lucas.martins@email.com',    'Redes de Computadores',
 NULL);

INSERT INTO atividade (id_evento, titulo, tipo, data, hora_inicio, hora_fim, local, vagas) VALUES
((SELECT id_evento FROM evento WHERE nome = 'Semana Acadêmica de Sistemas para Internet 2026'),
 'Abertura: o mercado de desenvolvimento web', 'palestra', '2026-05-18', '19:00', '20:30', 'Auditório', 80),
((SELECT id_evento FROM evento WHERE nome = 'Semana Acadêmica de Sistemas para Internet 2026'),
 'Minicurso de Git e GitHub', 'minicurso', '2026-05-19', '19:00', '22:00', 'Laboratório 1', 25),
((SELECT id_evento FROM evento WHERE nome = 'Semana Acadêmica de Sistemas para Internet 2026'),
 'Oficina de HTML e CSS acessível', 'oficina', '2026-05-20', '19:00', '22:00', 'Laboratório 2', 3),
((SELECT id_evento FROM evento WHERE nome = 'Semana Acadêmica de Sistemas para Internet 2026'),
 'Mesa-redonda: carreira em TI', 'mesa_redonda', '2026-05-21', '19:00', '21:00', 'Auditório', 60),
((SELECT id_evento FROM evento WHERE nome = 'Congresso de Tecnologia e Inovação do Triângulo'),
 'Inteligência Artificial na educação', 'palestra', '2026-09-14', '09:00', '10:30', 'Auditório Principal', 150),
((SELECT id_evento FROM evento WHERE nome = 'Congresso de Tecnologia e Inovação do Triângulo'),
 'Minicurso de Python para análise de dados', 'minicurso', '2026-09-15', '14:00', '18:00', 'Sala 3', 30),
((SELECT id_evento FROM evento WHERE nome = 'Congresso de Tecnologia e Inovação do Triângulo'),
 'Mesa-redonda: startups do Triângulo', 'mesa_redonda', '2026-09-16', '10:00', '12:00', 'Auditório Principal', 100),
((SELECT id_evento FROM evento WHERE nome = 'Seminário de Banco de Dados'),
 'Modelagem de dados na prática', 'palestra', '2026-12-03', '19:00', '20:00', 'Auditório', 100),
((SELECT id_evento FROM evento WHERE nome = 'Seminário de Banco de Dados'),
 'Oficina de SQL no Supabase', 'oficina', '2026-12-03', '20:00', '22:00', 'Laboratório 1', 20),
((SELECT id_evento FROM evento WHERE nome = 'Seminário de Segurança da Informação'),
 'Segurança em aplicações web', 'palestra', '2026-12-10', '19:00', '20:30', 'Auditório', 80),
((SELECT id_evento FROM evento WHERE nome = 'Semana Acadêmica de Computação 2027'),
 'Palestra de abertura 2027', 'palestra', '2027-03-15', '19:00', '20:00', 'Auditório', 120),
((SELECT id_evento FROM evento WHERE nome = 'Semana Acadêmica de Computação 2027'),
 'Minicurso de Spring Boot', 'minicurso', '2027-03-16', '19:00', '22:00', 'Laboratório 1', 25);

INSERT INTO atividade_palestrante (id_atividade, id_palestrante)
SELECT a.id_atividade, p.id_palestrante
FROM atividade a
JOIN palestrante p ON
     (a.titulo = 'Abertura: o mercado de desenvolvimento web'  AND p.email = 'anapaula.ribeiro@email.com')
  OR (a.titulo = 'Minicurso de Git e GitHub'                   AND p.email = 'carlos.mendes@email.com')
  OR (a.titulo = 'Oficina de HTML e CSS acessível'             AND p.email = 'juliana.prado@email.com')
  OR (a.titulo = 'Mesa-redonda: carreira em TI'                AND p.email = 'anapaula.ribeiro@email.com')
  OR (a.titulo = 'Mesa-redonda: carreira em TI'                AND p.email = 'carlos.mendes@email.com')
  OR (a.titulo = 'Inteligência Artificial na educação'         AND p.email = 'roberto.almeida@email.com')
  OR (a.titulo = 'Minicurso de Python para análise de dados'   AND p.email = 'fernanda.costa@email.com')
  OR (a.titulo = 'Mesa-redonda: startups do Triângulo'         AND p.email = 'roberto.almeida@email.com')
  OR (a.titulo = 'Mesa-redonda: startups do Triângulo'         AND p.email = 'fernanda.costa@email.com')
  OR (a.titulo = 'Modelagem de dados na prática'               AND p.email = 'fernanda.costa@email.com')
  OR (a.titulo = 'Oficina de SQL no Supabase'                  AND p.email = 'fernanda.costa@email.com')
  OR (a.titulo = 'Segurança em aplicações web'                 AND p.email = 'marcos.teixeira@email.com')
  OR (a.titulo = 'Palestra de abertura 2027'                   AND p.email = 'anapaula.ribeiro@email.com')
  OR (a.titulo = 'Minicurso de Spring Boot'                    AND p.email = 'carlos.mendes@email.com');

INSERT INTO inscricao (id_participante, id_evento, data_inscricao, situacao)
SELECT p.id_participante, e.id_evento, '2026-05-04 10:00', 'confirmada'
FROM participante p
JOIN evento e ON e.nome = 'Semana Acadêmica de Sistemas para Internet 2026'
WHERE p.email IN ('ana.souza@email.com', 'bruno.lima@email.com', 'camila.ferreira@email.com',
                  'diego.martins@email.com', 'eduarda.rocha@email.com', 'felipe.araujo@email.com',
                  'gabriela.nunes@email.com', 'henrique.castro@email.com', 'isabela.moreira@email.com',
                  'joao.alves@email.com');

INSERT INTO inscricao (id_participante, id_evento, data_inscricao, situacao)
SELECT p.id_participante, e.id_evento, '2026-05-06 15:30', 'cancelada'
FROM participante p
JOIN evento e ON e.nome = 'Semana Acadêmica de Sistemas para Internet 2026'
WHERE p.email = 'karina.duarte@email.com';

INSERT INTO inscricao (id_participante, id_evento, data_inscricao, situacao)
SELECT p.id_participante, e.id_evento, '2026-08-20 09:00', 'confirmada'
FROM participante p
JOIN evento e ON e.nome = 'Congresso de Tecnologia e Inovação do Triângulo'
WHERE p.email IN ('camila.ferreira@email.com', 'eduarda.rocha@email.com', 'henrique.castro@email.com',
                  'leonardo.pires@email.com', 'mariana.teixeira@email.com', 'natalia.gomes@email.com',
                  'otavio.ribeiro@email.com', 'paula.cardoso@email.com');

INSERT INTO inscricao (id_participante, id_evento, data_inscricao, situacao)
SELECT p.id_participante, e.id_evento, '2026-08-25 11:00', 'cancelada'
FROM participante p
JOIN evento e ON e.nome = 'Congresso de Tecnologia e Inovação do Triângulo'
WHERE p.email = 'rafael.monteiro@email.com';

INSERT INTO inscricao (id_participante, id_evento, data_inscricao, situacao)
SELECT p.id_participante, e.id_evento, '2026-11-16 14:00', 'confirmada'
FROM participante p
JOIN evento e ON e.nome = 'Seminário de Banco de Dados'
WHERE p.email IN ('ana.souza@email.com', 'bruno.lima@email.com', 'diego.martins@email.com',
                  'felipe.araujo@email.com', 'sabrina.lopes@email.com', 'thiago.barbosa@email.com');

INSERT INTO inscricao (id_participante, id_evento, data_inscricao, situacao)
SELECT p.id_participante, e.id_evento, '2026-11-20 18:45', 'pendente'
FROM participante p
JOIN evento e ON e.nome = 'Seminário de Banco de Dados'
WHERE p.email IN ('gabriela.nunes@email.com', 'isabela.moreira@email.com');

INSERT INTO inscricao (id_participante, id_evento, data_inscricao, situacao)
SELECT p.id_participante, e.id_evento, '2026-11-18 08:20', 'cancelada'
FROM participante p
JOIN evento e ON e.nome = 'Seminário de Banco de Dados'
WHERE p.email = 'joao.alves@email.com';

INSERT INTO inscricao (id_participante, id_evento, data_inscricao, situacao)
SELECT p.id_participante, e.id_evento, '2026-11-10 10:10', 'cancelada'
FROM participante p
JOIN evento e ON e.nome = 'Seminário de Segurança da Informação'
WHERE p.email IN ('leonardo.pires@email.com', 'mariana.teixeira@email.com');

INSERT INTO inscricao_atividade (id_inscricao, id_atividade, data_inscricao)
SELECT i.id_inscricao, a.id_atividade, i.data_inscricao
FROM inscricao i
JOIN participante p ON p.id_participante = i.id_participante
JOIN atividade a ON a.id_evento = i.id_evento
WHERE a.titulo = 'Abertura: o mercado de desenvolvimento web'
  AND p.email IN ('ana.souza@email.com', 'bruno.lima@email.com', 'camila.ferreira@email.com',
                  'diego.martins@email.com', 'eduarda.rocha@email.com', 'felipe.araujo@email.com',
                  'gabriela.nunes@email.com', 'henrique.castro@email.com');

INSERT INTO inscricao_atividade (id_inscricao, id_atividade, data_inscricao)
SELECT i.id_inscricao, a.id_atividade, i.data_inscricao
FROM inscricao i
JOIN participante p ON p.id_participante = i.id_participante
JOIN atividade a ON a.id_evento = i.id_evento
WHERE a.titulo = 'Minicurso de Git e GitHub'
  AND p.email IN ('ana.souza@email.com', 'bruno.lima@email.com', 'camila.ferreira@email.com',
                  'diego.martins@email.com', 'eduarda.rocha@email.com');

INSERT INTO inscricao_atividade (id_inscricao, id_atividade, data_inscricao)
SELECT i.id_inscricao, a.id_atividade, i.data_inscricao
FROM inscricao i
JOIN participante p ON p.id_participante = i.id_participante
JOIN atividade a ON a.id_evento = i.id_evento
WHERE a.titulo = 'Oficina de HTML e CSS acessível'
  AND p.email IN ('felipe.araujo@email.com', 'gabriela.nunes@email.com', 'henrique.castro@email.com');

INSERT INTO inscricao_atividade (id_inscricao, id_atividade, data_inscricao)
SELECT i.id_inscricao, a.id_atividade, i.data_inscricao
FROM inscricao i
JOIN participante p ON p.id_participante = i.id_participante
JOIN atividade a ON a.id_evento = i.id_evento
WHERE a.titulo = 'Mesa-redonda: carreira em TI'
  AND p.email IN ('ana.souza@email.com', 'camila.ferreira@email.com', 'isabela.moreira@email.com',
                  'joao.alves@email.com');

INSERT INTO inscricao_atividade (id_inscricao, id_atividade, data_inscricao)
SELECT i.id_inscricao, a.id_atividade, i.data_inscricao
FROM inscricao i
JOIN participante p ON p.id_participante = i.id_participante
JOIN atividade a ON a.id_evento = i.id_evento
WHERE a.titulo = 'Inteligência Artificial na educação'
  AND p.email IN ('camila.ferreira@email.com', 'eduarda.rocha@email.com', 'henrique.castro@email.com',
                  'leonardo.pires@email.com', 'mariana.teixeira@email.com', 'natalia.gomes@email.com',
                  'otavio.ribeiro@email.com', 'paula.cardoso@email.com');

INSERT INTO inscricao_atividade (id_inscricao, id_atividade, data_inscricao)
SELECT i.id_inscricao, a.id_atividade, i.data_inscricao
FROM inscricao i
JOIN participante p ON p.id_participante = i.id_participante
JOIN atividade a ON a.id_evento = i.id_evento
WHERE a.titulo = 'Minicurso de Python para análise de dados'
  AND p.email IN ('eduarda.rocha@email.com', 'leonardo.pires@email.com', 'natalia.gomes@email.com');

INSERT INTO inscricao_atividade (id_inscricao, id_atividade, data_inscricao)
SELECT i.id_inscricao, a.id_atividade, i.data_inscricao
FROM inscricao i
JOIN participante p ON p.id_participante = i.id_participante
JOIN atividade a ON a.id_evento = i.id_evento
WHERE a.titulo = 'Mesa-redonda: startups do Triângulo'
  AND p.email IN ('camila.ferreira@email.com', 'henrique.castro@email.com', 'otavio.ribeiro@email.com');

INSERT INTO inscricao_atividade (id_inscricao, id_atividade, data_inscricao)
SELECT i.id_inscricao, a.id_atividade, i.data_inscricao
FROM inscricao i
JOIN participante p ON p.id_participante = i.id_participante
JOIN atividade a ON a.id_evento = i.id_evento
WHERE a.titulo = 'Modelagem de dados na prática'
  AND p.email IN ('ana.souza@email.com', 'bruno.lima@email.com', 'diego.martins@email.com',
                  'felipe.araujo@email.com', 'sabrina.lopes@email.com');

INSERT INTO inscricao_atividade (id_inscricao, id_atividade, data_inscricao)
SELECT i.id_inscricao, a.id_atividade, i.data_inscricao
FROM inscricao i
JOIN participante p ON p.id_participante = i.id_participante
JOIN atividade a ON a.id_evento = i.id_evento
WHERE a.titulo = 'Oficina de SQL no Supabase'
  AND p.email IN ('ana.souza@email.com', 'diego.martins@email.com', 'thiago.barbosa@email.com');

INSERT INTO presenca (id_inscricao, id_atividade, data_hora_registro)
SELECT ia.id_inscricao, ia.id_atividade, a.data + a.hora_inicio
FROM inscricao_atividade ia
JOIN atividade a ON a.id_atividade = ia.id_atividade
JOIN inscricao i ON i.id_inscricao = ia.id_inscricao
JOIN participante p ON p.id_participante = i.id_participante
WHERE (a.titulo = 'Abertura: o mercado de desenvolvimento web'
       AND p.email NOT IN ('henrique.castro@email.com'))
   OR (a.titulo = 'Minicurso de Git e GitHub'
       AND p.email NOT IN ('camila.ferreira@email.com'))
   OR (a.titulo = 'Oficina de HTML e CSS acessível')
   OR (a.titulo = 'Mesa-redonda: carreira em TI'
       AND p.email NOT IN ('isabela.moreira@email.com'))
   OR (a.titulo = 'Inteligência Artificial na educação'
       AND p.email NOT IN ('otavio.ribeiro@email.com', 'paula.cardoso@email.com'))
   OR (a.titulo = 'Minicurso de Python para análise de dados')
   OR (a.titulo = 'Mesa-redonda: startups do Triângulo'
       AND p.email NOT IN ('henrique.castro@email.com'));
