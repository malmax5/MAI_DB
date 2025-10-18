SELECT 
    p.name AS participant_name,
    COUNT(DISTINCT oi.order_id) AS active_orders_count
FROM Participant p
JOIN OrderItem oi ON p.id = oi.participant_id
JOIN GroupOrder go ON oi.order_id = go.id
WHERE go.status = 'active'
GROUP BY p.id, p.name
HAVING COUNT(DISTINCT oi.order_id) = (
    SELECT COUNT(*) 
    FROM GroupOrder 
    WHERE status = 'active'
);
