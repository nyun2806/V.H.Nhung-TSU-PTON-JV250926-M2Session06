CREATE DATABASE ss6_bt4;
USE ss6_bt4;

CREATE TABLE IF NOT EXISTS orders (
    id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT,
    order_date DATE
);

CREATE TABLE IF NOT EXISTS order_details (
    order_id INT,
    product_id INT,
    quantity INT,
    price DOUBLE,
    PRIMARY KEY (order_id, product_id),
    FOREIGN KEY (order_id) REFERENCES orders(id)
);

INSERT INTO orders (customer_id, order_date) VALUES 
(1, '2025-12-01'), 
(2, '2025-12-05'),
(1, '2025-12-10');

INSERT INTO order_details (order_id, product_id, quantity, price) VALUES 
(1, 101, 1, 10000000), 
(1, 102, 2, 500000),   
(2, 103, 1, 15000000), 
(3, 101, 1, 10000000);

INSERT INTO orders (customer_id, order_date) VALUES (3, CURDATE());
SELECT * FROM orders;

INSERT INTO order_details (order_id, product_id, quantity, price) 
VALUES (LAST_INSERT_ID(), 105, 1, 20000000);
SELECT * FROM order_details;

SELECT SUM(quantity * price) AS total_revenue 
FROM order_details;

SELECT AVG(order_total) AS average_order_value
FROM (
    SELECT SUM(quantity * price) AS order_total 
    FROM order_details 
    GROUP BY order_id
) AS subquery;

SELECT order_id, SUM(quantity * price) AS total_amount
FROM order_details
GROUP BY order_id
ORDER BY total_amount DESC
LIMIT 1;

SELECT product_id, SUM(quantity) AS total_quantity_sold
FROM order_details
GROUP BY product_id
ORDER BY total_quantity_sold DESC
LIMIT 3;