CREATE DATABASE ss6_bt1;
USE ss6_bt1;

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

INSERT INTO categories (name) VALUES ('Điện tử'), ('Gia dụng');
SELECT * FROM categories;

INSERT INTO products (name, price, category_id) VALUES 
('iPhone 15', 22000000, 1),
('Laptop MacBook', 35000000, 1),
('Nồi cơm điện', 1500000, 2);
SELECT * FROM products;


UPDATE products 
SET price = 23000000 
WHERE id = 1;
SELECT id, price FROM products WHERE id = 1;


DELETE FROM products 
WHERE id = 3;
SELECT * FROM products;

SELECT p.id, p.name, p.price, c.name AS category_name
FROM products p
JOIN categories c ON p.category_id = c.id
ORDER BY p.price DESC;

SELECT c.name AS category_name, COUNT(p.id) AS product_count
FROM categories c
LEFT JOIN products p ON c.id = p.category_id
GROUP BY c.id, c.name;