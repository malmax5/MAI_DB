CREATE TABLE Organizer (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(150) UNIQUE NOT NULL,
    phone VARCHAR(20),
    rating NUMERIC(3,2) DEFAULT 0.00,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TYPE shop_type AS ENUM ('retail', 'supplier');
CREATE TABLE Shop (
    id SERIAL PRIMARY KEY,
    name VARCHAR(150) NOT NULL,
    contact_person VARCHAR(100),
    phone VARCHAR(20),
    address TEXT,
    type shop_type NOT NULL
);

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

CREATE TABLE Participant (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL,
    phone VARCHAR(20),
    address TEXT,
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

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

DELETE FROM OrderItem;
DELETE FROM GroupOrder;
DELETE FROM Product;
DELETE FROM Shop;
DELETE FROM Participant;
DELETE FROM Organizer;

INSERT INTO Organizer (name, email, phone, rating, created_at) VALUES
('Иванов Петр Сергеевич', 'ivanov.petr@mail.com', '+79161234567', 4.75, '2024-01-10 09:00:00'),
('Смирнова Анна Викторовна', 'smirnova.anna@mail.com', '+79162345678', 4.90, '2024-01-12 10:30:00'),
('Козлов Дмитрий Игоревич', 'kozlov.dmitry@mail.com', '+79163456789', 4.60, '2024-01-15 14:15:00');

INSERT INTO Shop (name, contact_person, phone, address, type) VALUES
('ООО "Фруктовый Рай"', 'Сергей Иванов', '+78005553535', 'г. Москва, ул. Ленина, д.1, офис 15', 'supplier'),
('ИП Сидоров "Овощная Лавка"', 'Алексей Сидоров', '+78005553536', 'г. Москва, ул. Садовая, д.25', 'retail'),
('ООО "Мясной Двор"', 'Мария Петрова', '+78005553537', 'г. Москва, ул. Мясницкая, д.10', 'supplier'),
('Кофейня "Arabica"', 'Ольга Ковалева', '+78005553538', 'г. Москва, ул. Кофейная, д.5', 'retail');

INSERT INTO Product (shop_id, name, description, price, unit, available_quantity, category) VALUES
(1, 'Яблоки Голден', 'Свежие яблоки сорта Голден, сладкие и сочные', 150.00, 'кг', 200, 'фрукты'),
(1, 'Бананы', 'Спелые бананы из Эквадора', 120.00, 'кг', 150, 'фрукты'),
(1, 'Апельсины', 'Сочные апельсины из Марокко', 180.00, 'кг', 100, 'фрукты'),
(1, 'Киви', 'Сладкие киви из Греции', 220.00, 'кг', 80, 'фрукты'),
(2, 'Картофель', 'Молодой картофель, мытый', 60.00, 'кг', 300, 'овощи'),
(2, 'Морковь', 'Свежая морковь, сладкая', 45.00, 'кг', 200, 'овощи'),
(2, 'Лук репчатый', 'Золотистый репчатый лук', 40.00, 'кг', 180, 'овощи'),
(2, 'Помидоры', 'Помидоры черри, сладкие', 250.00, 'кг', 120, 'овощи'),
(3, 'Куриная грудка', 'Филе куриной грудки, охлажденное', 350.00, 'кг', 100, 'мясо'),
(3, 'Говядина', 'Вырезка говяжья, премиум', 650.00, 'кг', 60, 'мясо'),
(3, 'Свинина', 'Свиная шея, нежная', 480.00, 'кг', 80, 'мясо'),
(4, 'Кофе в зернах Brazil', 'Арабика 100%, средней обжарки', 1200.00, 'упаковка 500г', 50, 'кофе'),
(4, 'Кофе молотый Colombia', 'Для турки и френч-пресса', 950.00, 'упаковка 250г', 40, 'кофе'),
(4, 'Чай зеленый Jasmine', 'Зеленый чай с жасмином', 600.00, 'упаковка 100г', 30, 'чай');

INSERT INTO Participant (name, email, phone, address, joined_at) VALUES
('Сидорова Анна Михайловна', 'sidorova.anna@mail.com', '+79167654321', 'г. Москва, ул. Пушкина, д.2, кв.15', '2024-01-16 14:20:00'),
('Петров Иван Сергеевич', 'petrov.ivan@mail.com', '+79168765432', 'г. Москва, ул. Гагарина, д.10, кв.42', '2024-01-17 11:30:00'),
('Ковалева Мария Дмитриевна', 'kovaleva.maria@mail.com', '+79169876543', 'г. Москва, ул. Цветочная, д.7, кв.18', '2024-01-18 16:45:00'),
('Николаев Алексей Петрович', 'nikolaev.alex@mail.com', '+79160987654', 'г. Москва, ул. Лесная, д.15, кв.33', '2024-01-19 09:15:00'),
('Орлова Екатерина Викторовна', 'orlova.ekaterina@mail.com', '+79161098765', 'г. Москва, ул. Солнечная, д.3, кв.27', '2024-01-20 13:20:00');

INSERT INTO GroupOrder (organizer_id, shop_id, title, description, status, min_participants, min_amount, current_amount, deadline, created_at) VALUES
(1, 1, 'Фрукты на неделю', 'Совместная покупка свежих фруктов для всей семьи', 'active', 5, 3000.00, 1850.00, '2024-02-05 23:59:59', '2024-01-25 10:00:00'),
(2, 2, 'Овощной набор', 'Заказ свежих овощей по выгодным ценам', 'active', 8, 4000.00, 3200.00, '2024-02-07 20:00:00', '2024-01-26 11:30:00'),
(3, 3, 'Мясо на месяц', 'Заморозка качественного мяса', 'completed', 10, 8000.00, 9450.00, '2024-01-30 18:00:00', '2024-01-20 09:00:00'),
(1, 4, 'Кофе и чай', 'Премиум кофе и чай для истинных ценителей', 'active', 3, 2000.00, 850.00, '2024-02-10 22:00:00', '2024-01-28 14:15:00');

INSERT INTO OrderItem (order_id, product_id, participant_id, quantity, total_price, selected_at) VALUES
(1, 1, 1, 3, 450.00, '2024-01-25 11:30:00'),
(1, 2, 1, 2, 240.00, '2024-01-25 11:30:00'),
(1, 1, 2, 2, 300.00, '2024-01-25 12:15:00'),
(1, 3, 2, 1, 180.00, '2024-01-25 12:15:00'),
(1, 4, 3, 1, 220.00, '2024-01-26 09:45:00'),
(1, 2, 3, 3, 360.00, '2024-01-26 09:45:00'),
(2, 5, 1, 5, 300.00, '2024-01-26 13:20:00'),
(2, 6, 1, 2, 90.00, '2024-01-26 13:20:00'),
(2, 7, 2, 3, 120.00, '2024-01-26 14:30:00'),
(2, 5, 4, 10, 600.00, '2024-01-27 10:15:00'),
(2, 6, 4, 5, 225.00, '2024-01-27 10:15:00'),
(2, 7, 5, 4, 160.00, '2024-01-27 16:40:00'),
(2, 8, 5, 1, 250.00, '2024-01-27 16:40:00'),
(3, 9, 1, 2, 700.00, '2024-01-20 11:00:00'),
(3, 10, 2, 3, 1950.00, '2024-01-20 12:30:00'),
(3, 11, 3, 5, 2400.00, '2024-01-21 09:15:00'),
(3, 9, 4, 4, 1400.00, '2024-01-21 14:20:00'),
(3, 10, 5, 2, 1300.00, '2024-01-22 17:45:00'),
(3, 11, 1, 3, 1440.00, '2024-01-23 10:30:00'),
(4, 12, 2, 1, 1200.00, '2024-01-28 15:30:00'),
(4, 14, 3, 1, 600.00, '2024-01-29 11:20:00');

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
    oi.selected_at
FROM OrderItem oi
JOIN Participant p ON oi.participant_id = p.id
JOIN Product pr ON oi.product_id = pr.id
WHERE oi.order_id = 1
ORDER BY p.name;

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

