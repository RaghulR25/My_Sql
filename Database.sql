

CREATE DATABASE ecommerce;
USE ecommerce;

CREATE TABLE customers (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(30),
    email VARCHAR(100),
    address VARCHAR(100)
);

CREATE TABLE orders (
    id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    total_amount DECIMAL(10,2),
    FOREIGN KEY (customer_id) REFERENCES customers(id)
);

CREATE TABLE products (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(30),
    price DECIMAL(10,2),
    description VARCHAR(100)
);


INSERT INTO customers (name, email, address) VALUES
('Ravi Kumar', 'ravi@example.com', 'Delhi, India'),
('Anita Sharma', 'anita@example.com', 'Mumbai, India'),
('Suresh Yadav', 'suresh@example.com', 'Chennai, India');

INSERT INTO products (name, price, description) VALUES
('Product A', 100.00, 'Sample description for product A'),
('Product B', 200.00, 'Sample description for product B'),
('Product C', 300.00, 'Sample description for product C');

INSERT INTO orders (customer_id, order_date, total_amount) VALUES
(1, CURDATE() - INTERVAL 10 DAY, 100.00),
(2, CURDATE() - INTERVAL 20 DAY, 200.00),
(3, CURDATE() - INTERVAL 40 DAY, 300.00);


SELECT DISTINCT c.id, c.name, c.email, c.address
FROM customers c
JOIN orders o ON c.id = o.customer_id
WHERE o.order_date >= CURDATE() - INTERVAL 30 DAY;


SELECT c.name, SUM(o.total_amount) AS total_spent
FROM customers c
JOIN orders o ON c.id = o.customer_id
GROUP BY c.id, c.name;


UPDATE products
SET price = 45.00
WHERE id = 3;  -- safer to use primary key

ALTER TABLE products
ADD discount DECIMAL(5,2) DEFAULT 0.00;


SELECT *
FROM products
ORDER BY price DESC
LIMIT 3;

CREATE TABLE order_items (
    id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT,
    product_id INT,
    quantity INT,
    FOREIGN KEY (order_id) REFERENCES orders(id),
    FOREIGN KEY (product_id) REFERENCES products(id)
);


INSERT INTO order_items (order_id, product_id, quantity) VALUES
(1, 1, 1),  -- Order 1 has Product A
(2, 2, 2),  -- Order 2 has Product B
(3, 3, 1);  -- Order 3 has Product C


SELECT DISTINCT c.name
FROM customers c
JOIN orders o ON c.id = o.customer_id
JOIN order_items oi ON o.id = oi.order_id
JOIN products p ON oi.product_id = p.id
WHERE p.name = 'Product A';


SELECT c.name, o.order_date
FROM customers c
JOIN orders o ON c.id = o.customer_id;


SELECT *
FROM orders
WHERE total_amount > 150.00;


SELECT AVG(total_amount) AS average_order_total
FROM orders;
