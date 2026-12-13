
CREATE DATABASE day07_sql;
USE `day07_sql`;
CREATE TABLE customers (
    customer_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_name VARCHAR(100),
    city VARCHAR(50),
    email VARCHAR(100)
);
CREATE TABLE products (
    product_id INT PRIMARY KEY AUTO_INCREMENT,
    product_name VARCHAR(100),
    price DECIMAL(10,2),
    category VARCHAR(50)
);
CREATE TABLE orders (
    order_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT,
    product_id INT,
    quantity INT,
    order_amount DECIMAL(10,2),
    order_date DATE,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);
INSERT INTO customers (customer_name, city, email)
VALUES
('Rahul', 'Pune', 'rahul@gmail.com'),
('Priya', 'Mumbai', 'priya@gmail.com'),
('Amit', 'Pune', 'amit@gmail.com'),
('Sneha', 'Nashik', 'sneha@gmail.com'),
('Rohan', 'Aurangabad', 'rohan@gmail.com');

INSERT INTO products (product_name, price, category)
VALUES
('Laptop', 55000, 'Electronics'),
('Mobile', 25000, 'Electronics'),
('Headphones', 2000, 'Accessories'),
('Keyboard', 1500, 'Accessories'),
('Monitor', 12000, 'Electronics');

INSERT INTO orders (customer_id, product_id, quantity, order_amount, order_date)
VALUES
(1, 1, 1, 55000, '2026-12-01'),
(2, 2, 2, 50000, '2026-12-02'),
(3, 3, 3, 6000, '2026-12-03'),
(4, 4, 2, 3000, '2026-12-03'),
(5, 5, 1, 12000, '2026-12-04'); 

SELECT * FROM customers;

SELECT * FROM customers
WHERE city = 'Pune';

SELECT * FROM orders
WHERE order_amount > 5000;

SELECT * FROM products;

SELECT * FROM products
WHERE price > 10000;

SELECT * FROM products
ORDER BY price ASC;

SELECT * FROM products
ORDER BY price DESC;

SELECT DISTINCT category
FROM products;

SELECT COUNT(*) AS total_customers
FROM customers;

SELECT SUM(order_amount) AS total_sales
FROM orders;

SELECT AVG(order_amount) AS average_order_value
FROM orders;

SELECT COUNT(*) AS total_orders
FROM orders;

SELECT * FROM customers
ORDER BY customer_name ASC;

SELECT * FROM orders
ORDER BY order_date ASC;

SELECT * FROM orders
WHERE quantity > 1;

SELECT * FROM orders
WHERE order_amount BETWEEN 5000 AND 30000;

SELECT customer_name, city,
CASE
    WHEN city = 'Pune' THEN 'Pune Customer'
    ELSE 'Other City Customer'
END AS customer_type
FROM customers;

SELECT * FROM customers
WHERE city IN ('Pune', 'Mumbai');

SELECT category, COUNT(*) AS total_products
FROM products
GROUP BY category;

SELECT category, COUNT(*) AS total_products
FROM products
GROUP BY category
HAVING COUNT(*) > 2;
