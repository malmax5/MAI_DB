SELECT 
    go.id as order_id,
    go.title as order_title,
    o.name as organizer_name,
    s.name as shop_name,
    go.current_amount,
    go.min_amount,
    go.deadline
FROM GroupOrder go
JOIN Organizer o ON go.organizer_id = o.id
JOIN Shop s ON go.shop_id = s.id
WHERE go.status = 'active';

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

SELECT 
    p.name as participant_name,
    pr.name as product_name,
    oi.quantity,
    pr.unit,
    oi.total_price,
    oi.selected_atSELECT 
    p.name as participant_name,
    COUNT(DISTINCT oi.order_id) as active_orders_count
FROM Participant p
JOIN OrderItem oi ON p.id = oi.participant_id
JOIN GroupOrder go ON oi.order_id = go.id
WHERE go.status = 'active'
GROUP BY p.id, p.name
HAVING active_orders_count = (
    SELECT COUNT(*) FROM GroupOrder WHERE status = 'active'
);
FROM OrderItem oi
JOIN Participant p ON oi.participant_id = p.id
JOIN Product pr ON oi.product_id = pr.id
WHERE oi.order_id = 1
ORDER BY p.name;

SELECT 
    p.name as participant_name,
    COUNT(DISTINCT oi.order_id) as active_orders_count
FROM Participant p
JOIN OrderItem oi ON p.id = oi.participant_id
JOIN GroupOrder go ON oi.order_id = go.id
WHERE go.status = 'active'
GROUP BY p.id, p.name
HAVING active_orders_count = (
    SELECT COUNT(*) FROM GroupOrder WHERE status = 'active'
);
