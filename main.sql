"""
# Лабораторная работа 2
"""

"""
## Создание таблиц
"""

"""
Таблица организаторов
"""

CREATE TABLE Organizer (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(150) UNIQUE NOT NULL,
    phone VARCHAR(20),
    rating NUMERIC(3,2) DEFAULT 0.00,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

"""
Таблица магазинов
"""

CREATE TYPE shop_type AS ENUM ('retail', 'supplier');
CREATE TABLE Shop (
    id SERIAL PRIMARY KEY,
    name VARCHAR(150) NOT NULL,
    contact_person VARCHAR(100),
    phone VARCHAR(20),
    address TEXT,
    type shop_type NOT NULL
);

"""
Таблица групповых заказов
"""

CREATE TYPE group_order_status AS ENUM ('active', 'completed', 'cancelled');
CREATE TABLE GroupOrder (
    id SERIAL PRIMARY KEY,
    organizer_id INT NOT NULL,
    shop_id INT NOT NULL,
    title VARCHAR(200) NOT NULL,
    description TEXT,
    status group_order_status DEFAULT 'active',
    min_participants INT DEFAULT 1,
    min_amount NUMERIC(10,2) NOT NULL,
    current_amount NUMERIC(10,2) DEFAULT 0.00,
    deadline TIMESTAMP NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (organizer_id) REFERENCES Organizer(id) ON DELETE CASCADE,
    FOREIGN KEY (shop_id) REFERENCES Shop(id) ON DELETE RESTRICT
);

"""
Таблица товаров
"""

CREATE TABLE Product (
    id SERIAL PRIMARY KEY,
    shop_id INT NOT NULL,
    name VARCHAR(200) NOT NULL,
    description TEXT,
    price NUMERIC(10,2) NOT NULL,
    unit VARCHAR(50) NOT NULL,
    available_quantity INT NOT NULL,
    category VARCHAR(100),

    FOREIGN KEY (shop_id) REFERENCES Shop(id) ON DELETE CASCADE
);

"""
Таблица участников
"""

CREATE TABLE Participant (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL,
    phone VARCHAR(20),
    address TEXT,
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

"""
Таблица позиций заказа
"""

CREATE TABLE OrderItem (
    id SERIAL PRIMARY KEY,
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    participant_id INT NOT NULL,
    quantity INT NOT NULL CHECK (quantity > 0),
    total_price NUMERIC(10,2) NOT NULL,
    selected_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (order_id) REFERENCES GroupOrder(id) ON DELETE CASCADE,
    FOREIGN KEY (product_id) REFERENCES Product(id) ON DELETE RESTRICT,
    FOREIGN KEY (participant_id) REFERENCES Participant(id) ON DELETE CASCADE,

    UNIQUE (order_id, participant_id, product_id)
);

"""
## Наполнениетаблиц тестовыми данными
"""

"""
Добавление организаторов
"""

INSERT INTO Organizer (name, email, phone, rating) VALUES
('Иван Петров', 'ivan.petrov@mail.ru', '+79161234567', 4.75),
('Мария Сидорова', 'maria.sid@yandex.ru', '+79035551234', 4.92),
('Алексей Козлов', 'alex.kozlov@gmail.com', '+79219876543', 4.35),
('Елена Волкова', 'elena.volk@mail.ru', '+79104563210', 4.88),
('Дмитрий Орлов', 'dmitry.orlov@yandex.ru', '+79032147896', 4.60);

"""
Добавление магазинов
"""

INSERT INTO Shop (name, contact_person, phone, address, type) VALUES
('Фермерские продукты', 'Ольга Иванова', '+78005551234', 'ул. Ленина, 15', 'supplier'),
('Овощная лавка', 'Петр Сидоров', '+78005001234', 'пр. Мира, 28', 'retail'),
('Молочная ферма', 'Анна Ковалева', '+78003334567', 'ул. Садовая, 42', 'supplier'),
('Рыбный цех', 'Сергей Морозов', '+78004445678', 'пр. Победы, 13', 'supplier'),
('Кофейная компания', 'Михаил Бобров', '+78007778901', 'ул. Центральная, 7', 'retail');

"""
Добавление товаров
"""

INSERT INTO Product (shop_id, name, description, price, unit, available_quantity, category) VALUES
(1, 'Органические яйца', 'Свежие фермерские яйца', 120.00, 'десяток', 50, 'молочные продукты'),
(1, 'Домашний сыр', 'Натуральный фермерский сыр', 450.00, 'кг', 25, 'молочные продукты'),
(2, 'Свежие помидоры', 'Помидоры черри', 180.00, 'кг', 100, 'овощи'),
(2, 'Огурцы грунтовые', 'Свежие огурцы', 90.00, 'кг', 80, 'овощи'),
(3, 'Молоко 3.2%', 'Пастеризованное молоко', 85.00, 'литр', 60, 'молочные продукты'),
(3, 'Сметана 20%', 'Домашняя сметана', 120.00, 'кг', 40, 'молочные продукты'),
(4, 'Филе семги', 'Свежее филе семги', 1200.00, 'кг', 15, 'рыба'),
(4, 'Креветки тигровые', 'Замороженные креветки', 800.00, 'кг', 20, 'морепродукты'),
(5, 'Кофе арабика', 'Зерновой кофе из Эфиопии', 1500.00, 'кг', 30, 'кофе'),
(5, 'Чай зеленый', 'Листовой зеленый чай', 600.00, 'кг', 45, 'чай');

"""
Добавление участников
"""

INSERT INTO Participant (name, email, phone, address) VALUES
('Анна Михайлова', 'anna.m@mail.ru', '+79161112233', 'ул. Ленина, 25, кв. 12'),
('Борис Николаев', 'boris.n@yandex.ru', '+79032223344', 'пр. Мира, 18, кв. 45'),
('Виктория Ким', 'vika.kim@gmail.com', '+79213334455', 'ул. Садовая, 33, кв. 8'),
('Геннадий Павлов', 'gena.p@mail.ru', '+79114445566', 'пр. Победы, 22, кв. 17'),
('Дарья Семенова', 'dasha.s@yandex.ru', '+79035556677', 'ул. Центральная, 9, кв. 23'),
('Евгений Воронов', 'evgen.v@mail.ru', '+79116667788', 'ул. Ленина, 42, кв. 56'),
('Зоя Иванова', 'zoya.i@gmail.com', '+79217778899', 'пр. Мира, 55, кв. 31');

"""
Добавление групповых заказов
"""

INSERT INTO GroupOrder (organizer_id, shop_id, title, description, status, min_participants, min_amount, current_amount, deadline) VALUES
(1, 1, 'Фермерские продукты на неделю', 'Заказ свежих фермерских продуктов', 'active', 5, 5000.00, 3200.00, '2024-12-25 18:00:00'),
(2, 2, 'Овощная корзина', 'Сезонные овощи по выгодным ценам', 'active', 3, 3000.00, 4500.00, '2024-12-20 20:00:00'),
(3, 3, 'Молочные продукты', 'Свежие молочные продукты от фермера', 'completed', 4, 4000.00, 5200.00, '2024-12-15 16:00:00'),
(1, 4, 'Рыбный день', 'Свежая рыба и морепродукты', 'active', 6, 8000.00, 6000.00, '2024-12-28 14:00:00'),
(4, 5, 'Кофейный клуб', 'Отборные сорта кофе и чая', 'cancelled', 2, 2000.00, 1500.00, '2024-12-10 12:00:00');

"""
Добавление позиций заказа
"""

INSERT INTO OrderItem (order_id, product_id, participant_id, quantity, total_price) VALUES
(1, 1, 1, 2, 240.00),
(1, 2, 1, 1, 450.00),
(1, 1, 2, 3, 360.00),
(1, 2, 3, 2, 900.00),
(1, 1, 4, 1, 120.00),
(2, 3, 2, 5, 900.00),
(2, 4, 2, 3, 270.00),
(2, 3, 3, 4, 720.00),
(2, 4, 4, 2, 180.00),
(2, 3, 5, 6, 1080.00),
(3, 5, 1, 10, 850.00),
(3, 6, 1, 2, 240.00),
(3, 5, 3, 8, 680.00),
(3, 6, 4, 3, 360.00),
(4, 7, 5, 2, 2400.00),
(4, 8, 5, 1, 800.00),
(4, 7, 6, 1, 1200.00),
(4, 8, 7, 2, 1600.00);

"""
## DML-операции
"""

"""
Вставка новых записей
"""

INSERT INTO Organizer (name, email, phone, rating) 
VALUES ('Светлана Новикова', 'svetlana.n@mail.ru', '+79169998877', 4.70);

INSERT INTO GroupOrder (organizer_id, shop_id, title, description, min_participants, min_amount, deadline) 
VALUES (5, 3, 'Сырная тарелка', 'Разные сорта сыра от фермера', 4, 6000.00, '2024-12-30 15:00:00');

"""
Обновление записей

"""

UPDATE Organizer 
SET rating = 4.85, phone = '+79161239999' 
WHERE email = 'ivan.petrov@mail.ru';

UPDATE Product 
SET price = price * 1.1, available_quantity = available_quantity - 10 
WHERE category = 'молочные продукты';

UPDATE GroupOrder 
SET status = 'completed', current_amount = 7500.00 
WHERE id = 2 AND current_amount >= min_amount;

"""
Удаление записей
"""

DELETE FROM OrderItem 
WHERE order_id IN (SELECT id FROM GroupOrder WHERE status = 'cancelled');

DELETE FROM Participant 
WHERE joined_at < '2024-01-01' 
AND id NOT IN (SELECT DISTINCT participant_id FROM OrderItem);

"""
## Запросы с агрегацией
"""

"""
Статистика по заказам по категориям товаров
"""

SELECT 
    p.category,
    COUNT(oi.id) as total_orders,
    SUM(oi.quantity) as total_quantity,
    SUM(oi.total_price) as total_revenue,
    AVG(oi.total_price) as avg_order_value,
    MIN(oi.total_price) as min_order_value,
    MAX(oi.total_price) as max_order_value
FROM OrderItem oi
JOIN Product p ON oi.product_id = p.id
GROUP BY p.category
HAVING SUM(oi.total_price) > 1000
ORDER BY total_revenue DESC;

"""
Рейтинг организаторов по сумме собранных заказов
"""

SELECT 
    o.name as organizer_name,
    o.rating,
    COUNT(go.id) as total_orders,
    SUM(go.current_amount) as total_collected,
    AVG(go.current_amount) as avg_order_amount
FROM Organizer o
JOIN GroupOrder go ON o.id = go.organizer_id
GROUP BY o.id, o.name, o.rating
HAVING COUNT(go.id) >= 1
ORDER BY total_collected DESC;

"""
Статистика по магазинам
"""

SELECT 
    s.name as shop_name,
    s.type,
    COUNT(DISTINCT go.id) as active_orders,
    COUNT(DISTINCT p.id) as total_products,
    SUM(p.available_quantity) as total_stock,
    AVG(p.price) as avg_product_price
FROM Shop s
LEFT JOIN GroupOrder go ON s.id = go.shop_id AND go.status = 'active'
LEFT JOIN Product p ON s.id = p.shop_id
GROUP BY s.id, s.name, s.type
ORDER BY active_orders DESC;

"""
Активность участников
"""

SELECT 
    p.name as participant_name,
    COUNT(oi.id) as total_orders,
    SUM(oi.quantity) as total_items,
    SUM(oi.total_price) as total_spent,
    AVG(oi.total_price) as avg_order_value
FROM Participant p
LEFT JOIN OrderItem oi ON p.id = oi.participant_id
GROUP BY p.id, p.name
HAVING COUNT(oi.id) > 0
ORDER BY total_spent DESC;

"""
## Запросы с соединениями таблиц
"""

"""
Детальная информация по активным заказам
"""

SELECT 
    go.title as order_title,
    o.name as organizer_name,
    o.rating as organizer_rating,
    s.name as shop_name,
    s.type as shop_type,
    go.min_participants,
    go.min_amount,
    go.current_amount,
    go.deadline,
    COUNT(DISTINCT oi.participant_id) as current_participants
FROM GroupOrder go
INNER JOIN Organizer o ON go.organizer_id = o.id
INNER JOIN Shop s ON go.shop_id = s.id
LEFT JOIN OrderItem oi ON go.id = oi.order_id
WHERE go.status = 'active'
GROUP BY go.id, o.name, o.rating, s.name, s.type
ORDER BY go.deadline ASC;

"""
Товары в заказах с детальной информацией
"""

SELECT 
    go.title as group_order,
    p.name as product_name,
    p.category,
    p.price as unit_price,
    oi.quantity,
    oi.total_price,
    part.name as participant_name,
    s.name as shop_name
FROM OrderItem oi
INNER JOIN GroupOrder go ON oi.order_id = go.id
INNER JOIN Product p ON oi.product_id = p.id
INNER JOIN Participant part ON oi.participant_id = part.id
INNER JOIN Shop s ON p.shop_id = s.id
WHERE go.status = 'active'
ORDER BY go.title, oi.total_price DESC;

"""
LEFT JOIN: Все организаторы и их заказы (даже если заказов нет)
"""

SELECT 
    o.name as organizer_name,
    o.email,
    o.rating,
    COUNT(go.id) as total_orders,
    COALESCE(SUM(go.current_amount), 0) as total_collected
FROM Organizer o
LEFT JOIN GroupOrder go ON o.id = go.organizer_id
GROUP BY o.id, o.name, o.email, o.rating
ORDER BY total_collected DESC;

"""
Магазины и их самые популярные товары
"""

SELECT 
    s.name as shop_name,
    p.name as product_name,
    p.category,
    p.price,
    COUNT(oi.id) as times_ordered,
    SUM(oi.quantity) as total_quantity_sold
FROM Shop s
INNER JOIN Product p ON s.id = p.shop_id
LEFT JOIN OrderItem oi ON p.id = oi.product_id
GROUP BY s.id, s.name, p.id, p.name, p.category, p.price
HAVING COUNT(oi.id) > 0
ORDER BY s.name, total_quantity_sold DESC;

"""
## Создание представлений
"""

"""
Представление: Сводка по организаторам
"""

CREATE VIEW organizer_summary AS
SELECT 
    o.id,
    o.name as organizer_name,
    o.email,
    o.rating,
    o.created_at,
    COUNT(go.id) as total_orders,
    COUNT(go.id) FILTER (WHERE go.status = 'active') as active_orders,
    COUNT(go.id) FILTER (WHERE go.status = 'completed') as completed_orders,
    COALESCE(SUM(go.current_amount), 0) as total_collected_amount,
    COALESCE(AVG(go.current_amount), 0) as avg_order_amount,
    COALESCE(MAX(go.current_amount), 0) as max_order_amount
FROM Organizer o
LEFT JOIN GroupOrder go ON o.id = go.organizer_id
GROUP BY o.id, o.name, o.email, o.rating, o.created_at;

"""
Представление: Топ товаров по продажам
"""

CREATE VIEW top_products AS
SELECT 
    p.id,
    p.name as product_name,
    p.category,
    p.price,
    s.name as shop_name,
    COUNT(oi.id) as total_orders,
    SUM(oi.quantity) as total_quantity_sold,
    SUM(oi.total_price) as total_revenue,
    AVG(oi.quantity) as avg_quantity_per_order
FROM Product p
JOIN Shop s ON p.shop_id = s.id
LEFT JOIN OrderItem oi ON p.id = oi.product_id
GROUP BY p.id, p.name, p.category, p.price, s.name
HAVING COUNT(oi.id) > 0
ORDER BY total_revenue DESC;

"""
Представление: Активные заказы с подробной информацией
"""

CREATE VIEW active_orders_detail AS
SELECT 
    go.id,
    go.title,
    go.description,
    go.min_participants,
    go.min_amount,
    go.current_amount,
    go.deadline,
    go.created_at,
    o.name as organizer_name,
    o.rating as organizer_rating,
    s.name as shop_name,
    s.type as shop_type,
    s.contact_person,
    COUNT(DISTINCT oi.participant_id) as current_participants,
    ROUND((go.current_amount / NULLIF(go.min_amount, 0)) * 100, 2) as progress_percent,
    CASE 
        WHEN COUNT(DISTINCT oi.participant_id) >= go.min_participants AND go.current_amount >= go.min_amount 
        THEN 'Цель достигнута'
        ELSE 'В процессе'
    END as status_description
FROM GroupOrder go
JOIN Organizer o ON go.organizer_id = o.id
JOIN Shop s ON go.shop_id = s.id
LEFT JOIN OrderItem oi ON go.id = oi.order_id
WHERE go.status = 'active'
GROUP BY go.id, o.name, o.rating, s.name, s.type, s.contact_person;

"""
#### Примеры использования представлений
"""

SELECT * FROM organizer_summary WHERE total_orders > 0 ORDER BY total_collected_amount DESC;

SELECT * FROM top_products WHERE total_revenue > 1000 ORDER BY total_revenue DESC LIMIT 10;

SELECT * FROM active_orders_detail WHERE progress_percent < 100 ORDER BY deadline ASC;