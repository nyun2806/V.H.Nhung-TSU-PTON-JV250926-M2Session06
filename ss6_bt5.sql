CREATE DATABASE IF NOT EXISTS ss6_bt5;
USE ss6_bt5;

CREATE TABLE categories (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(255) NOT NULL
);

CREATE TABLE products (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(255) NOT NULL,
    price DOUBLE NOT NULL,
    category_id INT,
    FOREIGN KEY (category_id) REFERENCES categories(id)
);

CREATE TABLE customers (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL
);

CREATE TABLE orders (
    id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT,
    order_date DATE,
    FOREIGN KEY (customer_id) REFERENCES customers(id)
);

CREATE TABLE order_details (
    order_id INT,
    product_id INT,
    quantity INT,
    price DOUBLE,
    PRIMARY KEY (order_id, product_id),
    FOREIGN KEY (order_id) REFERENCES orders(id),
    FOREIGN KEY (product_id) REFERENCES products(id)
);

INSERT INTO categories (name) VALUES ('Điện tử'), ('Gia dụng');
SELECT * FROM categories;

INSERT INTO products (name, price, category_id) VALUES  
('iPhone 15', 25000000, 1),
('Tủ lạnh Samsung', 15000000, 2),
('Chuột Logitech', 500000, 1);
SELECT * FROM products;

INSERT INTO customers (name, email) VALUES  
('Vũ Hồng Nhung', 'vhn@gmail.com'),
('Trần Thị Na', 'ttn@gmail.com'),
('Vũ Hữu Cường', 'vhc@gmail.com'),
('Lê Thị Tuyết', 'ltt@gmail.com'),
('Phạm Minh Hoàng', 'pmh@gmail.com');
SELECT * FROM customers;

INSERT INTO orders (customer_id, order_date) VALUES  
(1, '2025-12-25'),
(2, '2025-12-28');
SELECT * FROM orders;

INSERT INTO order_details (order_id, product_id, quantity, price) VALUES  
(1, 1, 1, 25000000),  
(1, 3, 2, 500000),   
(2, 2, 1, 15000000); 
SELECT * FROM order_details;

INSERT INTO products (name, price, category_id) VALUES 
('Laptop Dell XPS', 35000000, 1),
('Lò vi sóng Sharp', 2500000, 2);
SELECT * FROM products;

SELECT p.name AS product_name, c.name AS category_name 
FROM products p JOIN categories c ON p.category_id = c.id;

SELECT c.name, COUNT(o.id) AS order_count 
FROM customers c LEFT JOIN orders o ON c.id = o.customer_id GROUP BY c.id;

SELECT c.name, SUM(od.quantity * od.price) AS total_spent
FROM customers c
JOIN orders o ON c.id = o.customer_id
JOIN order_details od ON o.id = od.order_id
GROUP BY c.id ORDER BY total_spent DESC LIMIT 5;

SELECT p.* FROM products p 
LEFT JOIN order_details od ON p.id = od.product_id WHERE od.product_id IS NULL;

SELECT DISTINCT c.name FROM customers c
JOIN orders o ON c.id = o.customer_id
JOIN order_details od ON o.id = od.order_id
JOIN products p ON od.product_id = p.id
WHERE p.category_id = (
    SELECT category_id FROM products GROUP BY category_id ORDER BY COUNT(*) DESC LIMIT 1
);