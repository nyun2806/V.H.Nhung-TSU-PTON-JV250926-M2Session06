CREATE DATABASE ss6_bt3;
USE ss6_bt3;

CREATE TABLE IF NOT EXISTS categories (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(255) NOT NULL
);

CREATE TABLE IF NOT EXISTS products (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(255) NOT NULL,
    price DOUBLE NOT NULL,
    category_id INT,
    FOREIGN KEY (category_id) REFERENCES categories(id)
);

INSERT INTO categories (name) VALUES 
('Điện tử'), 
('Gia dụng'), 
('Phụ kiện');

INSERT INTO products (name, price, category_id) VALUES 
('iPhone 15 Pro', 28000000, 1),
('Samsung Galaxy S23', 19000000, 1),
('Tủ lạnh LG Side by Side', 15500000, 2),
('Máy giặt Electrolux', 9000000, 2),
('Ốp lưng iPhone', 250000, 3),
('Sạc dự phòng Anker', 850000, 3),
('Tai nghe AirPods Pro', 5500000, 1),
('Lò vi sóng Sharp', 2200000, 2);

SELECT * FROM products 
WHERE price BETWEEN 1000000 AND 10000000;

SELECT * FROM products 
WHERE name LIKE '%iPhone%';

SELECT c.name AS category_name, AVG(p.price) AS average_price
FROM products p
JOIN categories c ON p.category_id = c.id
GROUP BY c.name;

SELECT * FROM products 
WHERE price > (SELECT AVG(price) FROM products);

SELECT category_id, MIN(price) AS min_price
FROM products
GROUP BY category_id;