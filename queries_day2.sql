CREATE DATABASE IF NOT EXISTS join_practice;
USE join_practice;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS customers;
CREATE TABLE customers (
  customer_id INT PRIMARY KEY,
  customer_name VARCHAR(100) NOT NULL,
  city VARCHAR(60)
);
CREATE TABLE products (
  product_id INT PRIMARY KEY,
  product_name VARCHAR(100) NOT NULL,
  category VARCHAR(60)
);
CREATE TABLE employees (
  employee_id INT PRIMARY KEY,
  employee_name VARCHAR(100) NOT NULL,
  manager_id INT NULL,
  department VARCHAR(60),
  FOREIGN KEY (manager_id) REFERENCES employees(employee_id)
);
CREATE TABLE orders (
  order_id INT PRIMARY KEY,
  customer_id INT,
  product_id INT,
  order_date DATE,
  quantity INT NOT NULL,
  amount DECIMAL(10, 2) NOT NULL,
  FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
  FOREIGN KEY (product_id) REFERENCES products(product_id)
);
INSERT INTO customers
VALUES (1, 'Ananya Rao', 'Bengaluru'),
(2, 'Rahul Kumar', 'Mysuru'),
  (3, 'Sneha Shetty', 'Bengaluru'),
(4, 'Arjun Nair', 'Mangaluru'),
  (5, 'Priya Das', 'Hubballi');
INSERT INTO products
VALUES (101, 'Laptop', 'Electronics'),
(102, 'Mouse', 'Accessories'),
  (103, 'Office Chair', 'Furniture'),
(104, 'Monitor', 'Electronics'),
  (105, 'Desk', 'Furniture');
INSERT INTO employees
VALUES (1, 'Meera Shah', NULL, 'Management'),
(2, 'Rohan Iyer', 1, 'Sales'),
  (3, 'Kavya Rao', 1, 'Analytics'),
(4, 'Amit Das', 2, 'Sales'),
  (5, 'Nisha Menon', 2, 'Sales'),
(6, 'Dev Patel', 3, 'Analytics');
INSERT INTO orders
VALUES (1001, 1, 101, '2026-01-10', 1, 55000.00),
  (1002, 1, 102, '2026-01-12', 2, 1500.00),
  (1003, 2, 103, '2026-02-02', 1, 6500.00),
  (1004, 3, 104, '2026-02-18', 2, 24000.00),
  (1005, 4, 102, '2026-03-05', 1, 750.00);
-- 1. INNER JOIN: only matching customers and orders.
SELECT c.customer_id,
  c.customer_name,
  o.order_id,
  o.amount
FROM customers AS c
  INNER JOIN orders AS o ON c.customer_id = o.customer_id
ORDER BY c.customer_id,
  o.order_id;
-- 2. LEFT JOIN: every customer, including those without orders.
SELECT c.customer_id,
  c.customer_name,
  o.order_id,
  o.amount
FROM customers AS c
  LEFT JOIN orders AS o ON c.customer_id = o.customer_id
ORDER BY c.customer_id,
  o.order_id;
-- 3. RIGHT JOIN: every order and its matching customer.
SELECT c.customer_name,
  o.order_id,
  o.order_date,
  o.amount
FROM customers AS c
  RIGHT JOIN orders AS o ON c.customer_id = o.customer_id
ORDER BY o.order_id;
-- 4. FULL OUTER JOIN equivalent in MySQL (LEFT JOIN UNION RIGHT JOIN).
SELECT c.customer_id,
  c.customer_name,
  o.order_id,
  o.amount
FROM customers AS c
  LEFT JOIN orders AS o ON c.customer_id = o.customer_id
UNION
SELECT c.customer_id,
  c.customer_name,
  o.order_id,
  o.amount
FROM customers AS c
  RIGHT JOIN orders AS o ON c.customer_id = o.customer_id;
-- 5. A one-to-many join repeats a customer for each matching order.
-- This is expected relational behavior, not necessarily duplicate data.
SELECT c.customer_id,
  c.customer_name,
  o.order_id,
  o.amount
FROM customers AS c
  INNER JOIN orders AS o ON c.customer_id = o.customer_id
ORDER BY c.customer_id,
  o.order_id;
-- 6. Fix repeated customer rows when the report needs one row per customer:
-- aggregate the many-side table.
SELECT c.customer_id,
  c.customer_name,
  COUNT(o.order_id) AS order_count,
  COALESCE(SUM(o.amount), 0) AS total_spent
FROM customers AS c
  LEFT JOIN orders AS o ON c.customer_id = o.customer_id
GROUP BY c.customer_id,
  c.customer_name
ORDER BY c.customer_id;
-- 7. Pre-aggregate orders before joining (useful when joining multiple
-- one-to-many tables, to prevent inflated totals).
SELECT c.customer_id,
  c.customer_name,
  COALESCE(ot.total_spent, 0) AS total_spent
FROM customers AS c
  LEFT JOIN (
    SELECT customer_id,
      SUM(amount) AS total_spent
    FROM orders
    GROUP BY customer_id
  ) AS ot ON c.customer_id = ot.customer_id
ORDER BY c.customer_id;
-- 8. SELF-JOIN: find pairs of employees who report to the same manager.
SELECT e1.employee_name AS employee_one,
  e2.employee_name AS employee_two,
  m.employee_name AS manager_name
FROM employees AS e1
  INNER JOIN employees AS e2 ON e1.manager_id = e2.manager_id
  INNER JOIN employees AS m ON e1.manager_id = m.employee_id
WHERE e1.employee_id < e2.employee_id
ORDER BY manager_name,
  employee_one,
  employee_two;
-- 9. SELF-JOIN: show each employee and their manager.
SELECT e.employee_name AS employee_name,
  m.employee_name AS manager_name,
  e.department
FROM employees AS e
  LEFT JOIN employees AS m ON e.manager_id = m.employee_id
ORDER BY e.employee_id;
-- 10. Join three related tables, using readable table aliases.
SELECT c.customer_name,
  o.order_id,
  p.product_name,
  p.category,
  o.quantity,
  o.amount
FROM orders AS o
  INNER JOIN customers AS c ON o.customer_id = c.customer_id
  INNER JOIN products AS p ON o.product_id = p.product_id
ORDER BY o.order_id;