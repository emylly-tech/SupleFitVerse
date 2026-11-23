SELECT 
    pr.nome AS produto_nome,
    pr.category AS categoria,
    SUM(ip.quantidade) AS total_unidades_vendidas,
    COUNT(ip.pedido_id) AS total_pedidos_envolvidos
FROM itens_pedido ip
INNER JOIN produtos pr ON ip.produto_id = pr.id
GROUP BY pr.id, pr.nome, pr.category
ORDER BY total_unidades_vendidas DESC;