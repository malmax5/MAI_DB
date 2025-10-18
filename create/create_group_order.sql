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
