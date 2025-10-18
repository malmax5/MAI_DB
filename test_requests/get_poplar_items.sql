SELECT 
    pr.name as product_name,
    SUM(oi.quantity) as total_quantity,
    SUM(oi.total_price) as total_revenue,
    s.name as shop_name
FROM OrderItem oi
JOIN Product pr ON oi.product_id = pr.id
JOIN Shop s ON pr.shop_id = s.id
GROUP BY pr.id, pr.name, s.name
ORDER BY total_quantity DESC
LIMIT 3;
