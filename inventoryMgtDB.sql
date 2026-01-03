-- 1. Creation of all entities
CREATE TABLE users (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(255),
    email VARCHAR(255) UNIQUE,
    password VARCHAR(255),
    role ENUM('admin', 'customer'),
    createdAt DATETIME DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE admins (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    user_id BIGINT,
    permissions VARCHAR(255),
    FOREIGN KEY (user_id) REFERENCES users(id)
);

CREATE TABLE customers (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    user_id BIGINT,
    address VARCHAR(255),
    contact VARCHAR(255),
    FOREIGN KEY (user_id) REFERENCES users(id)
);

CREATE TABLE categories (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    name CHAR(255),
    description CHAR(255),
    active BOOLEAN
);

CREATE TABLE items (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(255),
    price DECIMAL(10,2),
    unit VARCHAR(255),
    min_order_qty INT,
    category_id BIGINT,
    FOREIGN KEY (category_id) REFERENCES categories(id)
);

CREATE TABLE orders (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    customer_id BIGINT,
    item_id BIGINT,
    quantity INT,
    status VARCHAR(255) DEFAULT 'pending',
    order_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (customer_id) REFERENCES customers(id),
    FOREIGN KEY (item_id) REFERENCES items(id)
);

-- 2. Insert records (following the hierarchy)
INSERT INTO categories (name, active) VALUES ('Food', true), ('Household', true), ('FarmTools', true);

INSERT INTO items (name, price, unit, min_order_qty, category_id) VALUES 
('Rice', 1000.00, 'kg', 5, 1),
('Table', 10000.00, 'piece', 1, 2),
('Shovel', 2500.00, 'piece', 1, 3);

-- First, create the base user
INSERT INTO users (name, email, role) VALUES ('Alice Admin', 'admin@xtrading.com', 'admin');
INSERT INTO users (name, email, role) VALUES ('Bob Buyer', 'bob@gmail.com', 'customer');

-- Second, link them to their specific role tables
INSERT INTO admins (user_id, permissions) VALUES (1, 'all_access');
INSERT INTO customers (user_id, address, contact) VALUES (2, '123 Tech Lane', '555-0199');

-- Third, place an order using the CUSTOMER_ID (not user_id)
INSERT INTO orders (customer_id, item_id, quantity) VALUES (1, 1, 10);

-- 3. Get records from two or more entities
SELECT * FROM items; 
SELECT * FROM customers;

-- 4. Update records from two or more entities
UPDATE items SET price = 1100.00 WHERE name = 'Rice';
UPDATE orders SET status = 'approved' WHERE id = 1;

-- 5. Delete records from two or more entities
DELETE FROM orders WHERE status = 'disapproved';
DELETE FROM items WHERE id = 99; -- Example ID

-- 6. Query records using JOINS (Multi-table join)
-- This joins Users -> Customers -> Orders -> Items
SELECT u.name AS Customer_Name, i.name AS Product, o.quantity, o.status
FROM users u
JOIN customers c ON u.id = c.user_id
JOIN orders o ON c.id = o.customer_id
JOIN items i ON o.item_id = i.id;