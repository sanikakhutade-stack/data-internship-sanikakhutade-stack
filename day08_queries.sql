use day07_sql;
select*from orders;

create table employees(
employee_id INT primary key auto_increment,
employee_name VARCHAR(100),
department VARCHAR(50),
salary DECIMAL(10,2)
);
INSERT INTO employees (employee_name, department, salary)
VALUES
('Rahul', 'IT', 45000),
('Priya', 'HR', 35000),
('Amit', 'IT', 55000),
('Sneha', 'Finance', 40000),
('Rohan', 'IT', 50000),
('Pooja', 'HR', 45000),
('Neha', 'Finance', 60000),
('Karan', 'IT', 35000);

select*from employees;

SELECT
    employee_name,
    department,
    salary,
    ROW_NUMBER() OVER (
        PARTITION BY department
        ORDER BY salary DESC
    ) AS row_num
FROM employees;

SELECT
    employee_name,
    department,
    salary,
    RANK() OVER (
        PARTITION BY department
        ORDER BY salary DESC
    ) AS salary_rank
FROM employees;

SELECT
    employee_name,
    department,
    salary,
    DENSE_RANK() OVER (
        PARTITION BY department
        ORDER BY salary DESC
    ) AS salary_rank
FROM employees;

SELECT
    employee_name,
    salary,
    LAG(salary) OVER (
        ORDER BY salary DESC
    ) AS previous_salary
FROM employees;

SELECT
    employee_name,
    salary,
    LEAD(salary) OVER (
        ORDER BY salary DESC
    ) AS next_salary
FROM employees;

select*from orders;

INSERT INTO orders
(customer_id, product_id, quantity, order_amount, order_date)
VALUES
(1, 2, 1, 25000, '2026-11-05'),
(2, 3, 2, 4000, '2026-11-12'),
(3, 5, 1, 12000, '2026-11-20'),
(4, 4, 3, 4500, '2026-11-25');

SELECT
    DATE_FORMAT(order_date, '%Y-%m') AS month,
    SUM(order_amount) AS monthly_revenue
FROM orders
GROUP BY DATE_FORMAT(order_date, '%Y-%m')
ORDER BY month;

WITH monthly_sales AS (
    SELECT
        DATE_FORMAT(order_date, '%Y-%m') AS month,
        SUM(order_amount) AS revenue
    FROM orders
    GROUP BY DATE_FORMAT(order_date, '%Y-%m')
)
SELECT
    month,
    revenue,
    LAG(revenue) OVER (ORDER BY month) AS previous_month_revenue
FROM monthly_sales;

WITH monthly_sales AS (
    SELECT
        DATE_FORMAT(order_date, '%Y-%m') AS month,
        SUM(order_amount) AS revenue
    FROM orders
    GROUP BY DATE_FORMAT(order_date, '%Y-%m')
),
previous_sales AS (
    SELECT
        month,
        revenue,
        LAG(revenue) OVER (ORDER BY month) AS previous_revenue
    FROM monthly_sales
)
SELECT
    month,
    revenue,
    previous_revenue,
    ROUND(
        ((revenue - previous_revenue) / previous_revenue) * 100,
        2
    ) AS mom_growth_percentage
FROM previous_sales;

SELECT
    c.customer_name,
    SUM(o.order_amount) AS total_spent
FROM customers c
INNER JOIN orders o
ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name
ORDER BY total_spent DESC
LIMIT 3;

WITH product_sales AS (
    SELECT
        p.product_name,
        p.category,
        SUM(o.quantity) AS total_sold
    FROM products p
    INNER JOIN orders o
    ON p.product_id = o.product_id
    GROUP BY p.product_id, p.product_name, p.category
),
ranked_products AS (
    SELECT
        product_name,
        category,
        total_sold,
        DENSE_RANK() OVER (
            PARTITION BY category
            ORDER BY total_sold DESC
        ) AS product_rank
    FROM product_sales
)
SELECT *
FROM ranked_products
WHERE product_rank <= 3;

SELECT
    customers.customer_name,
    orders.order_amount
FROM customers
INNER JOIN orders
ON customers.customer_id = orders.customer_id;

SELECT
    customers.customer_name,
    orders.order_amount
FROM customers
LEFT JOIN orders
ON customers.customer_id = orders.customer_id;

SELECT *
FROM products
WHERE price > (
    SELECT AVG(price)
    FROM products
);

WITH high_salary AS (
    SELECT *
    FROM employees
    WHERE salary > 40000
)
SELECT * FROM high_salary;

SELECT
    c.customer_name,
    SUM(o.order_amount) AS total_spent,
    DENSE_RANK() OVER (
        ORDER BY SUM(o.order_amount) DESC
    ) AS customer_rank
FROM customers c
JOIN orders o
ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name;

SELECT *
FROM customers
WHERE customer_id IN (
    SELECT customer_id
    FROM orders
);

SELECT
    employee_name,
    department,
    salary
FROM employees
ORDER BY salary DESC
LIMIT 3;

SELECT
    employee_name,
    salary,
    RANK() OVER (ORDER BY salary DESC) AS salary_rank
FROM employees;

SELECT
    p.category,
    SUM(o.order_amount) AS total_sales
FROM products p
JOIN orders o
ON p.product_id = o.product_id
GROUP BY p.category;