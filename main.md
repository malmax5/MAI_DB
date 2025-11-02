# Лабораторная работа 2

## Создание таблиц

Таблица организаторов

```sql
CREATE TABLE Organizer (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(150) UNIQUE NOT NULL,
    phone VARCHAR(20),
    rating NUMERIC(3,2) DEFAULT 0.00,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
```



Таблица магазинов

```sql
CREATE TYPE shop_type AS ENUM ('retail', 'supplier');
CREATE TABLE Shop (
    id SERIAL PRIMARY KEY,
    name VARCHAR(150) NOT NULL,
    contact_person VARCHAR(100),
    phone VARCHAR(20),
    address TEXT,
    type shop_type NOT NULL
);
```



Таблица групповых заказов

```sql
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
```



Таблица товаров

```sql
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
```



Таблица участников

```sql
CREATE TABLE Participant (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL,
    phone VARCHAR(20),
    address TEXT,
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
```



Таблица позиций заказа

```sql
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
```



## Наполнениетаблиц тестовыми данными

Добавление организаторов

```sql
INSERT INTO Organizer (name, email, phone, rating) VALUES
('Иван Петров', 'ivan.petrov@mail.ru', '+79161234567', 4.75),
('Мария Сидорова', 'maria.sid@yandex.ru', '+79035551234', 4.92),
('Алексей Козлов', 'alex.kozlov@gmail.com', '+79219876543', 4.35),
('Елена Волкова', 'elena.volk@mail.ru', '+79104563210', 4.88),
('Дмитрий Орлов', 'dmitry.orlov@yandex.ru', '+79032147896', 4.60);
```

```
5 rows affected
```


Добавление магазинов

```sql
INSERT INTO Shop (name, contact_person, phone, address, type) VALUES
('Фермерские продукты', 'Ольга Иванова', '+78005551234', 'ул. Ленина, 15', 'supplier'),
('Овощная лавка', 'Петр Сидоров', '+78005001234', 'пр. Мира, 28', 'retail'),
('Молочная ферма', 'Анна Ковалева', '+78003334567', 'ул. Садовая, 42', 'supplier'),
('Рыбный цех', 'Сергей Морозов', '+78004445678', 'пр. Победы, 13', 'supplier'),
('Кофейная компания', 'Михаил Бобров', '+78007778901', 'ул. Центральная, 7', 'retail');
```

```
5 rows affected
```


Добавление товаров

```sql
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
```

```
10 rows affected
```


Добавление участников

```sql
INSERT INTO Participant (name, email, phone, address) VALUES
('Анна Михайлова', 'anna.m@mail.ru', '+79161112233', 'ул. Ленина, 25, кв. 12'),
('Борис Николаев', 'boris.n@yandex.ru', '+79032223344', 'пр. Мира, 18, кв. 45'),
('Виктория Ким', 'vika.kim@gmail.com', '+79213334455', 'ул. Садовая, 33, кв. 8'),
('Геннадий Павлов', 'gena.p@mail.ru', '+79114445566', 'пр. Победы, 22, кв. 17'),
('Дарья Семенова', 'dasha.s@yandex.ru', '+79035556677', 'ул. Центральная, 9, кв. 23'),
('Евгений Воронов', 'evgen.v@mail.ru', '+79116667788', 'ул. Ленина, 42, кв. 56'),
('Зоя Иванова', 'zoya.i@gmail.com', '+79217778899', 'пр. Мира, 55, кв. 31');
```

```
7 rows affected
```


Добавление групповых заказов

```sql
INSERT INTO GroupOrder (organizer_id, shop_id, title, description, status, min_participants, min_amount, current_amount, deadline) VALUES
(1, 1, 'Фермерские продукты на неделю', 'Заказ свежих фермерских продуктов', 'active', 5, 5000.00, 3200.00, '2024-12-25 18:00:00'),
(2, 2, 'Овощная корзина', 'Сезонные овощи по выгодным ценам', 'active', 3, 3000.00, 4500.00, '2024-12-20 20:00:00'),
(3, 3, 'Молочные продукты', 'Свежие молочные продукты от фермера', 'completed', 4, 4000.00, 5200.00, '2024-12-15 16:00:00'),
(1, 4, 'Рыбный день', 'Свежая рыба и морепродукты', 'active', 6, 8000.00, 6000.00, '2024-12-28 14:00:00'),
(4, 5, 'Кофейный клуб', 'Отборные сорта кофе и чая', 'cancelled', 2, 2000.00, 1500.00, '2024-12-10 12:00:00');
```

```
5 rows affected
```


Добавление позиций заказа

```sql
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
```

```
18 rows affected
```


## DML-операции

Вставка новых записей

```sql
INSERT INTO Organizer (name, email, phone, rating) 
VALUES ('Светлана Новикова', 'svetlana.n@mail.ru', '+79169998877', 4.70);
```

```
1 rows affected
```


```sql
INSERT INTO GroupOrder (organizer_id, shop_id, title, description, min_participants, min_amount, deadline) 
VALUES (5, 3, 'Сырная тарелка', 'Разные сорта сыра от фермера', 4, 6000.00, '2024-12-30 15:00:00');
```

```
1 rows affected
```


Обновление записей


```sql
UPDATE Organizer 
SET rating = 4.85, phone = '+79161239999' 
WHERE email = 'ivan.petrov@mail.ru';
```

```
6 rows affected
```


```sql
UPDATE Product 
SET price = price * 1.1, available_quantity = available_quantity - 10 
WHERE category = 'молочные продукты';
```



```sql
UPDATE GroupOrder 
SET status = 'completed', current_amount = 7500.00 
WHERE id = 2 AND current_amount >= min_amount;
```



Удаление записей

```sql
DELETE FROM OrderItem 
WHERE order_id IN (SELECT id FROM GroupOrder WHERE status = 'cancelled');
```



```sql
DELETE FROM Participant 
WHERE joined_at < '2024-01-01' 
AND id NOT IN (SELECT DISTINCT participant_id FROM OrderItem);
```



## Запросы с агрегацией

Статистика по заказам по категориям товаров

```sql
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
```

<table border="1"><thead><tr><th>category</th><th>total_orders</th><th>total_quantity</th><th>total_revenue</th><th>avg_order_value</th><th>min_order_value</th><th>max_order_value</th></tr></thead><tbody><tr><td>молочные продукты</td><td>9</td><td>32</td><td>4200.00</td><td>466.6666666666666667</td><td>120.00</td><td>900.00</td></tr><tr><td>рыба</td><td>2</td><td>3</td><td>3600.00</td><td>1800.0000000000000000</td><td>1200.00</td><td>2400.00</td></tr><tr><td>овощи</td><td>5</td><td>20</td><td>3150.00</td><td>630.0000000000000000</td><td>180.00</td><td>1080.00</td></tr><tr><td>морепродукты</td><td>2</td><td>3</td><td>2400.00</td><td>1200.0000000000000000</td><td>800.00</td><td>1600.00</td></tr></tbody></table>

Рейтинг организаторов по сумме собранных заказов

```sql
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
```

<table border="1"><thead><tr><th>organizer_name</th><th>rating</th><th>total_orders</th><th>total_collected</th><th>avg_order_amount</th></tr></thead><tbody><tr><td>Иван Петров</td><td>4.85</td><td>2</td><td>9200.00</td><td>4600.0000000000000000</td></tr><tr><td>Мария Сидорова</td><td>4.92</td><td>1</td><td>7500.00</td><td>7500.0000000000000000</td></tr><tr><td>Алексей Козлов</td><td>4.35</td><td>1</td><td>5200.00</td><td>5200.0000000000000000</td></tr><tr><td>Елена Волкова</td><td>4.88</td><td>1</td><td>1500.00</td><td>1500.0000000000000000</td></tr><tr><td>Дмитрий Орлов</td><td>4.60</td><td>1</td><td>0.00</td><td>0.00000000000000000000</td></tr></tbody></table>

Статистика по магазинам

```sql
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
```

<table border="1"><thead><tr><th>shop_name</th><th>type</th><th>active_orders</th><th>total_products</th><th>total_stock</th><th>avg_product_price</th></tr></thead><tbody><tr><td>Фермерские продукты</td><td>supplier</td><td>1</td><td>2</td><td>35</td><td>344.8500000000000000</td></tr><tr><td>Молочная ферма</td><td>supplier</td><td>1</td><td>2</td><td>60</td><td>124.0250000000000000</td></tr><tr><td>Рыбный цех</td><td>supplier</td><td>1</td><td>2</td><td>35</td><td>1000.0000000000000000</td></tr><tr><td>Овощная лавка</td><td>retail</td><td>0</td><td>2</td><td>180</td><td>135.0000000000000000</td></tr><tr><td>Кофейная компания</td><td>retail</td><td>0</td><td>2</td><td>75</td><td>1050.0000000000000000</td></tr></tbody></table>

Активность участников

```sql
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
```

<table border="1"><thead><tr><th>participant_name</th><th>total_orders</th><th>total_items</th><th>total_spent</th><th>avg_order_value</th></tr></thead><tbody><tr><td>Дарья Семенова</td><td>3</td><td>9</td><td>4280.00</td><td>1426.6666666666666667</td></tr><tr><td>Виктория Ким</td><td>3</td><td>14</td><td>2300.00</td><td>766.6666666666666667</td></tr><tr><td>Анна Михайлова</td><td>4</td><td>15</td><td>1780.00</td><td>445.0000000000000000</td></tr><tr><td>Зоя Иванова</td><td>1</td><td>2</td><td>1600.00</td><td>1600.0000000000000000</td></tr><tr><td>Борис Николаев</td><td>3</td><td>11</td><td>1530.00</td><td>510.0000000000000000</td></tr><tr><td>Евгений Воронов</td><td>1</td><td>1</td><td>1200.00</td><td>1200.0000000000000000</td></tr><tr><td>Геннадий Павлов</td><td>3</td><td>6</td><td>660.00</td><td>220.0000000000000000</td></tr></tbody></table>

## Запросы с соединениями таблиц

Детальная информация по активным заказам

```sql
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
```

<table border="1"><thead><tr><th>order_title</th><th>organizer_name</th><th>organizer_rating</th><th>shop_name</th><th>shop_type</th><th>min_participants</th><th>min_amount</th><th>current_amount</th><th>deadline</th><th>current_participants</th></tr></thead><tbody><tr><td>Фермерские продукты на неделю</td><td>Иван Петров</td><td>4.85</td><td>Фермерские продукты</td><td>supplier</td><td>5</td><td>5000.00</td><td>3200.00</td><td>"2024-12-25T15:00:00.000Z"</td><td>4</td></tr><tr><td>Рыбный день</td><td>Иван Петров</td><td>4.85</td><td>Рыбный цех</td><td>supplier</td><td>6</td><td>8000.00</td><td>6000.00</td><td>"2024-12-28T11:00:00.000Z"</td><td>3</td></tr><tr><td>Сырная тарелка</td><td>Дмитрий Орлов</td><td>4.60</td><td>Молочная ферма</td><td>supplier</td><td>4</td><td>6000.00</td><td>0.00</td><td>"2024-12-30T12:00:00.000Z"</td><td>0</td></tr></tbody></table>

Товары в заказах с детальной информацией

```sql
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
```

<table border="1"><thead><tr><th>group_order</th><th>product_name</th><th>category</th><th>unit_price</th><th>quantity</th><th>total_price</th><th>participant_name</th><th>shop_name</th></tr></thead><tbody><tr><td>Рыбный день</td><td>Филе семги</td><td>рыба</td><td>1200.00</td><td>2</td><td>2400.00</td><td>Дарья Семенова</td><td>Рыбный цех</td></tr><tr><td>Рыбный день</td><td>Креветки тигровые</td><td>морепродукты</td><td>800.00</td><td>2</td><td>1600.00</td><td>Зоя Иванова</td><td>Рыбный цех</td></tr><tr><td>Рыбный день</td><td>Филе семги</td><td>рыба</td><td>1200.00</td><td>1</td><td>1200.00</td><td>Евгений Воронов</td><td>Рыбный цех</td></tr><tr><td>Рыбный день</td><td>Креветки тигровые</td><td>морепродукты</td><td>800.00</td><td>1</td><td>800.00</td><td>Дарья Семенова</td><td>Рыбный цех</td></tr><tr><td>Фермерские продукты на неделю</td><td>Домашний сыр</td><td>молочные продукты</td><td>495.00</td><td>2</td><td>900.00</td><td>Виктория Ким</td><td>Фермерские продукты</td></tr><tr><td>Фермерские продукты на неделю</td><td>Домашний сыр</td><td>молочные продукты</td><td>495.00</td><td>1</td><td>450.00</td><td>Анна Михайлова</td><td>Фермерские продукты</td></tr><tr><td>Фермерские продукты на неделю</td><td>Органические яйца</td><td>молочные продукты</td><td>132.00</td><td>3</td><td>360.00</td><td>Борис Николаев</td><td>Фермерские продукты</td></tr><tr><td>Фермерские продукты на неделю</td><td>Органические яйца</td><td>молочные продукты</td><td>132.00</td><td>2</td><td>240.00</td><td>Анна Михайлова</td><td>Фермерские продукты</td></tr><tr><td>Фермерские продукты на неделю</td><td>Органические яйца</td><td>молочные продукты</td><td>132.00</td><td>1</td><td>120.00</td><td>Геннадий Павлов</td><td>Фермерские продукты</td></tr></tbody></table>

LEFT JOIN: Все организаторы и их заказы (даже если заказов нет)

```sql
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
```

<table border="1"><thead><tr><th>organizer_name</th><th>email</th><th>rating</th><th>total_orders</th><th>total_collected</th></tr></thead><tbody><tr><td>Иван Петров</td><td>ivan.petrov@mail.ru</td><td>4.85</td><td>2</td><td>9200.00</td></tr><tr><td>Мария Сидорова</td><td>maria.sid@yandex.ru</td><td>4.92</td><td>1</td><td>7500.00</td></tr><tr><td>Алексей Козлов</td><td>alex.kozlov@gmail.com</td><td>4.35</td><td>1</td><td>5200.00</td></tr><tr><td>Елена Волкова</td><td>elena.volk@mail.ru</td><td>4.88</td><td>1</td><td>1500.00</td></tr><tr><td>Дмитрий Орлов</td><td>dmitry.orlov@yandex.ru</td><td>4.60</td><td>1</td><td>0.00</td></tr><tr><td>Светлана Новикова</td><td>svetlana.n@mail.ru</td><td>4.70</td><td>0</td><td>0</td></tr></tbody></table>

Магазины и их самые популярные товары

```sql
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
```

<table border="1"><thead><tr><th>shop_name</th><th>product_name</th><th>category</th><th>price</th><th>times_ordered</th><th>total_quantity_sold</th></tr></thead><tbody><tr><td>Молочная ферма</td><td>Молоко 3.2%</td><td>молочные продукты</td><td>93.50</td><td>2</td><td>18</td></tr><tr><td>Молочная ферма</td><td>Сметана 20%</td><td>молочные продукты</td><td>132.00</td><td>2</td><td>5</td></tr><tr><td>Овощная лавка</td><td>Свежие помидоры</td><td>овощи</td><td>180.00</td><td>3</td><td>15</td></tr><tr><td>Овощная лавка</td><td>Огурцы грунтовые</td><td>овощи</td><td>90.00</td><td>2</td><td>5</td></tr><tr><td>Рыбный цех</td><td>Филе семги</td><td>рыба</td><td>1200.00</td><td>2</td><td>3</td></tr><tr><td>Рыбный цех</td><td>Креветки тигровые</td><td>морепродукты</td><td>800.00</td><td>2</td><td>3</td></tr><tr><td>Фермерские продукты</td><td>Органические яйца</td><td>молочные продукты</td><td>132.00</td><td>3</td><td>6</td></tr><tr><td>Фермерские продукты</td><td>Домашний сыр</td><td>молочные продукты</td><td>495.00</td><td>2</td><td>3</td></tr></tbody></table>

## Создание представлений

Представление: Сводка по организаторам

```sql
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
```



Представление: Топ товаров по продажам

```sql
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
```



Представление: Активные заказы с подробной информацией

```sql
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
```



#### Примеры использования представлений

```sql
SELECT * FROM organizer_summary WHERE total_orders > 0 ORDER BY total_collected_amount DESC;
```

<table border="1"><thead><tr><th>id</th><th>organizer_name</th><th>email</th><th>rating</th><th>created_at</th><th>total_orders</th><th>active_orders</th><th>completed_orders</th><th>total_collected_amount</th><th>avg_order_amount</th><th>max_order_amount</th></tr></thead><tbody><tr><td>1</td><td>Иван Петров</td><td>ivan.petrov@mail.ru</td><td>4.85</td><td>"2025-11-01T06:58:46.742Z"</td><td>2</td><td>2</td><td>0</td><td>9200.00</td><td>4600.0000000000000000</td><td>6000.00</td></tr><tr><td>2</td><td>Мария Сидорова</td><td>maria.sid@yandex.ru</td><td>4.92</td><td>"2025-11-01T06:58:46.742Z"</td><td>1</td><td>0</td><td>1</td><td>7500.00</td><td>7500.0000000000000000</td><td>7500.00</td></tr><tr><td>3</td><td>Алексей Козлов</td><td>alex.kozlov@gmail.com</td><td>4.35</td><td>"2025-11-01T06:58:46.742Z"</td><td>1</td><td>0</td><td>1</td><td>5200.00</td><td>5200.0000000000000000</td><td>5200.00</td></tr><tr><td>4</td><td>Елена Волкова</td><td>elena.volk@mail.ru</td><td>4.88</td><td>"2025-11-01T06:58:46.742Z"</td><td>1</td><td>0</td><td>0</td><td>1500.00</td><td>1500.0000000000000000</td><td>1500.00</td></tr><tr><td>5</td><td>Дмитрий Орлов</td><td>dmitry.orlov@yandex.ru</td><td>4.60</td><td>"2025-11-01T06:58:46.742Z"</td><td>1</td><td>1</td><td>0</td><td>0.00</td><td>0.00000000000000000000</td><td>0.00</td></tr></tbody></table>

```sql
SELECT * FROM top_products WHERE total_revenue > 1000 ORDER BY total_revenue DESC LIMIT 10;
```

<table border="1"><thead><tr><th>id</th><th>product_name</th><th>category</th><th>price</th><th>shop_name</th><th>total_orders</th><th>total_quantity_sold</th><th>total_revenue</th><th>avg_quantity_per_order</th></tr></thead><tbody><tr><td>7</td><td>Филе семги</td><td>рыба</td><td>1200.00</td><td>Рыбный цех</td><td>2</td><td>3</td><td>3600.00</td><td>1.5000000000000000</td></tr><tr><td>3</td><td>Свежие помидоры</td><td>овощи</td><td>180.00</td><td>Овощная лавка</td><td>3</td><td>15</td><td>2700.00</td><td>5.0000000000000000</td></tr><tr><td>8</td><td>Креветки тигровые</td><td>морепродукты</td><td>800.00</td><td>Рыбный цех</td><td>2</td><td>3</td><td>2400.00</td><td>1.5000000000000000</td></tr><tr><td>5</td><td>Молоко 3.2%</td><td>молочные продукты</td><td>93.50</td><td>Молочная ферма</td><td>2</td><td>18</td><td>1530.00</td><td>9.0000000000000000</td></tr><tr><td>2</td><td>Домашний сыр</td><td>молочные продукты</td><td>495.00</td><td>Фермерские продукты</td><td>2</td><td>3</td><td>1350.00</td><td>1.5000000000000000</td></tr></tbody></table>

```sql
SELECT * FROM active_orders_detail WHERE progress_percent < 100 ORDER BY deadline ASC;
```

<table border="1"><thead><tr><th>id</th><th>title</th><th>description</th><th>min_participants</th><th>min_amount</th><th>current_amount</th><th>deadline</th><th>created_at</th><th>organizer_name</th><th>organizer_rating</th><th>shop_name</th><th>shop_type</th><th>contact_person</th><th>current_participants</th><th>progress_percent</th><th>status_description</th></tr></thead><tbody><tr><td>1</td><td>Фермерские продукты на неделю</td><td>Заказ свежих фермерских продуктов</td><td>5</td><td>5000.00</td><td>3200.00</td><td>"2024-12-25T15:00:00.000Z"</td><td>"2025-11-01T06:58:52.801Z"</td><td>Иван Петров</td><td>4.85</td><td>Фермерские продукты</td><td>supplier</td><td>Ольга Иванова</td><td>4</td><td>64.00</td><td>В процессе</td></tr><tr><td>4</td><td>Рыбный день</td><td>Свежая рыба и морепродукты</td><td>6</td><td>8000.00</td><td>6000.00</td><td>"2024-12-28T11:00:00.000Z"</td><td>"2025-11-01T06:58:52.801Z"</td><td>Иван Петров</td><td>4.85</td><td>Рыбный цех</td><td>supplier</td><td>Сергей Морозов</td><td>3</td><td>75.00</td><td>В процессе</td></tr><tr><td>6</td><td>Сырная тарелка</td><td>Разные сорта сыра от фермера</td><td>4</td><td>6000.00</td><td>0.00</td><td>"2024-12-30T12:00:00.000Z"</td><td>"2025-11-01T06:58:57.091Z"</td><td>Дмитрий Орлов</td><td>4.60</td><td>Молочная ферма</td><td>supplier</td><td>Анна Ковалева</td><td>0</td><td>0.00</td><td>В процессе</td></tr></tbody></table>

