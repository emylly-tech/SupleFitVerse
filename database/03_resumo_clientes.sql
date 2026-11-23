-- ============================================================================
-- CONSULTA DE AGREGAÇÃO: RESUMO DE PEDIDOS POR CLIENTE (LEFT JOIN + GROUP BY)
-- ============================================================================
SELECT 
    c.id,
    c.nome,
    c.email,
    COUNT(p.id) AS total_pedidos,
    COALESCE(SUM(p.valor_total), 0) AS valor_gasto_total
FROM clientes c
LEFT JOIN pedidos p ON c.id = p.cliente_id
GROUP BY c.id, c.nome, c.email;