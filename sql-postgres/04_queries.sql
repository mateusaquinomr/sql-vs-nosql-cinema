--- Ingressos vendidos com informações completas 
SELECT 
    f.titulo AS filme,
    c.nome AS cliente,
    s.data,
    s.horario,
    i.poltrona,
    i.tipo,
    i.valor
FROM ingresso i
JOIN venda v ON i.venda_id = v.id
JOIN cliente c ON v.cliente_id = c.id
JOIN sessao s ON i.sessao_id = s.id
JOIN filme f ON s.filme_id = f.id
ORDER BY s.data, s.horario;

--- Faturamento total por filme
SELECT 
    f.titulo AS filme,
    COUNT(i.id) AS ingressos_vendidos,
    SUM(i.valor) AS faturamento_total
FROM ingresso i
JOIN sessao s ON i.sessao_id = s.id
JOIN filme f ON s.filme_id = f.id
GROUP BY f.titulo
ORDER BY faturamento_total DESC;

--- Sessões disponíveis com filtro por data 
SELECT 
    f.titulo AS filme,
    sa.nome AS sala,
    s.data,
    s.horario,
    s.idioma
FROM sessao s
JOIN filme f ON s.filme_id = f.id
JOIN sala sa ON s.sala_id = sa.id
WHERE s.status = 'Disponivel' 
  AND s.data >= '2026-07-05'
ORDER BY s.data;

--- Vendedor com maior número de vendas
SELECT 
    ve.nome AS vendedor,
    COUNT(vd.id) AS total_vendas,
    SUM(vd.valor_total) AS valor_total_vendido
FROM venda vd
JOIN vendedor ve ON vd.vendedor_id = ve.id
GROUP BY ve.nome
ORDER BY valor_total_vendido DESC;

--- Clientes que compraram ingresso Inteira 
SELECT DISTINCT
    c.nome AS cliente,
    c.email,
    f.titulo AS filme
FROM cliente c
JOIN venda v ON c.id = v.cliente_id
JOIN ingresso i ON v.id = i.venda_id
JOIN sessao s ON i.sessao_id = s.id
JOIN filme f ON s.filme_id = f.id
WHERE i.tipo = 'Inteira';

SELECT * FROM ingresso;