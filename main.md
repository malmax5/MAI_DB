# Лабораторная работа 1

Создание таблиц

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



### Дииаграмма для PlantUML

```sql
@startuml GroupBuyingERD

!define PRIMARY_KEY(x) <b><color:red>*x*</color></b>
!define FOREIGN_KEY(x) <color:blue><i>x</i></color>

entity Organizer {
  PRIMARY_KEY(id): INTEGER
  --
  name: VARCHAR(100)
  email: VARCHAR(150)
  phone: VARCHAR(20)
  rating: DECIMAL(3,2)
  created_at: DATETIME
}

entity "Group Order" as GroupOrder {
  PRIMARY_KEY(id): INTEGER
  --
  FOREIGN_KEY(organizer_id): INTEGER
  FOREIGN_KEY(shop_id): INTEGER
  title: VARCHAR(200)
  description: TEXT
  status: ENUM('active', 'completed', 'cancelled')
  min_participants: INTEGER
  min_amount: DECIMAL(10,2)
  current_amount: DECIMAL(10,2)
  deadline: DATETIME
  created_at: DATETIME
}

entity Shop {
  PRIMARY_KEY(id): INTEGER
  --
  name: VARCHAR(150)
  contact_person: VARCHAR(100)
  phone: VARCHAR(20)
  address: TEXT
  type: ENUM('retail', 'supplier')
}

entity Product {
  PRIMARY_KEY(id): INTEGER
  --
  FOREIGN_KEY(shop_id): INTEGER
  name: VARCHAR(200)
  description: TEXT
  price: DECIMAL(10,2)
  unit: VARCHAR(50)
  available_quantity: INTEGER
  category: VARCHAR(100)
}

entity Participant {
  PRIMARY_KEY(id): INTEGER
  --
  name: VARCHAR(100)
  email: VARCHAR(150)
  phone: VARCHAR(20)
  address: TEXT
  joined_at: DATETIME
}

entity OrderItem {
  PRIMARY_KEY(id): INTEGER
  --
  FOREIGN_KEY(order_id): INTEGER
  FOREIGN_KEY(product_id): INTEGER
  FOREIGN_KEY(participant_id): INTEGER
  quantity: INTEGER
  total_price: DECIMAL(10,2)
  selected_at: DATETIME
}

' Relationships
Organizer ||--o{ GroupOrder : creates
Shop ||--o{ GroupOrder : supplies
Shop ||--o{ Product : offers
GroupOrder ||--o{ OrderItem : contains
Product ||--o{ OrderItem : selected_as
Participant ||--o{ OrderItem : chooses

@enduml
```



