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
