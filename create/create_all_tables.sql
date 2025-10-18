-- Таблица организаторов
CREATE TABLE Organizer (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(150) UNIQUE NOT NULL,
    phone VARCHAR(20),
    rating NUMERIC(3,2) DEFAULT 0.00,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Таблица магазинов
CREATE TYPE shop_type AS ENUM ('retail', 'supplier');

CREATE TABLE Shop (
    id SERIAL PRIMARY KEY,
    name VARCHAR(150) NOT NULL,
    contact_person VARCHAR(100),
    phone VARCHAR(20),
    address TEXT,
    type shop_type NOT NULL
);

-- Таблица групповых заказов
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

-- Таблица товаров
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

-- Таблица участников
CREATE TABLE Participant (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL,
    phone VARCHAR(20),
    address TEXT,
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Таблица позиций заказа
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
