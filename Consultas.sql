-- ============================================================
-- PROJETO: ANÁLISE DE ACIDENTES DE TRÂNSITO EM PERNAMBUCO
-- ARQUIVO: consultas.sql
-- BANCO DE DADOS: SQLite
-- ============================================================
-- As consultas abaixo utilizam as tabelas principais do projeto.
-- Execute cada consulta separadamente no SQLite/LETOS.

-- 1. Quantidade total de acidentes por fonte de dados
SELECT
    f.sigla_fonte AS fonte,
    COUNT(*) AS total_acidentes
FROM ACIDENTE a
JOIN FONTE_DE_DADOS f
    ON f.id_fonte = a.id_fonte
GROUP BY f.sigla_fonte
ORDER BY total_acidentes DESC;


-- 2. Quantidade de acidentes por classificação e fonte
SELECT
    f.sigla_fonte AS fonte,
    c.descricao_classificacao AS classificacao,
    COUNT(*) AS total_acidentes
FROM ACIDENTE a
JOIN FONTE_DE_DADOS f
    ON f.id_fonte = a.id_fonte
JOIN CLASSIFICACAO_DO_ACIDENTE c
    ON c.id_classificacao = a.id_classificacao
GROUP BY
    f.sigla_fonte,
    c.descricao_classificacao
ORDER BY
    f.sigla_fonte,
    total_acidentes DESC;


-- 3. Horários com maior ocorrência de acidentes em cada fonte
-- O SUBSTR extrai a hora (HH) do campo hora_acidente.
SELECT
    f.sigla_fonte AS fonte,
    SUBSTR(a.hora_acidente, 1, 2) AS hora,
    COUNT(*) AS total_acidentes
FROM ACIDENTE a
JOIN FONTE_DE_DADOS f
    ON f.id_fonte = a.id_fonte
WHERE a.hora_acidente IS NOT NULL
GROUP BY
    f.sigla_fonte,
    SUBSTR(a.hora_acidente, 1, 2)
ORDER BY
    f.sigla_fonte,
    total_acidentes DESC;


-- 4. Quantidade de acidentes por município
SELECT
    l.municipio,
    COUNT(*) AS total_acidentes
FROM ACIDENTE a
JOIN LOCALIDADE l
    ON l.id_localidade = a.id_localidade
GROUP BY l.municipio
ORDER BY total_acidentes DESC;


-- 5. Condições climáticas registradas nos acidentes
-- A análise climática depende dos registros que possuem id_clima.
-- No conjunto utilizado, esse campo está disponível para a PRF.
SELECT
    c.descricao_clima AS condicao_climatica,
    COUNT(*) AS total_acidentes
FROM ACIDENTE a
JOIN CONDICAO_CLIMATICA c
    ON c.id_clima = a.id_clima
JOIN FONTE_DE_DADOS f
    ON f.id_fonte = a.id_fonte
WHERE f.sigla_fonte = 'PRF'
GROUP BY c.descricao_clima
ORDER BY total_acidentes DESC;


-- 6. Quantidade de acidentes por categoria de participante
-- SUM(quantidade) soma as quantidades registradas em ENVOLVIMENTO.
SELECT
    c.descricao_categoria AS categoria,
    SUM(e.quantidade) AS total_participantes
FROM ENVOLVIMENTO e
JOIN CATEGORIA_DE_PARTICIPANTE c
    ON c.id_categoria = e.id_categoria
GROUP BY c.descricao_categoria
ORDER BY total_participantes DESC;


-- 7. Total de acidentes com feridos e vítimas fatais por fonte
SELECT
    f.sigla_fonte AS fonte,
    SUM(COALESCE(a.quantidade_feridos, 0)) AS total_feridos,
    SUM(COALESCE(a.quantidade_mortos, 0)) AS total_mortos
FROM ACIDENTE a
JOIN FONTE_DE_DADOS f
    ON f.id_fonte = a.id_fonte
GROUP BY f.sigla_fonte
ORDER BY f.sigla_fonte;


-- 8. Consulta detalhada de acidentes
-- Exibe informações do acidente, fonte, classificação e localidade.
SELECT
    a.id_acidente,
    f.sigla_fonte AS fonte,
    a.data_acidente,
    a.hora_acidente,
    a.tipo_acidente,
    c.descricao_classificacao AS classificacao,
    l.municipio,
    l.bairro,
    l.via_ou_rodovia,
    a.total_veiculos,
    a.total_vitimas,
    a.quantidade_feridos,
    a.quantidade_mortos
FROM ACIDENTE a
JOIN FONTE_DE_DADOS f
    ON f.id_fonte = a.id_fonte
JOIN CLASSIFICACAO_DO_ACIDENTE c
    ON c.id_classificacao = a.id_classificacao
JOIN LOCALIDADE l
    ON l.id_localidade = a.id_localidade
ORDER BY a.data_acidente DESC, a.hora_acidente DESC;

