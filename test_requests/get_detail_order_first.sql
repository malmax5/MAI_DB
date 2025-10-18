SELECT 
    p.name as participant_name,
    pr.name as product_name,
    oi.quantity,
    pr.unit,
    oi.total_price,
    oi.selected_at
FROM OrderItem oi
JOIN Participant p ON oi.participant_id = p.id
JOIN Product pr ON oi.product_id = pr.id
WHERE oi.order_id = 1
ORDER BY p.name;
