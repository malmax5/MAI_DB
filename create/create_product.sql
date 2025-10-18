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
