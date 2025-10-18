CREATE TYPE shop_type AS ENUM ('retail', 'supplier');

CREATE TABLE Shop (
    id SERIAL PRIMARY KEY,
    name VARCHAR(150) NOT NULL,
    contact_person VARCHAR(100),
    phone VARCHAR(20),
    address TEXT,
    type shop_type NOT NULL
);
