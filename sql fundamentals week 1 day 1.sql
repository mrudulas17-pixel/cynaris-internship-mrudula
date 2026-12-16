CREATE DATABASE IF NOT EXISTS sales_practice;
USE sales_practice;
DROP TABLE IF EXISTS sales;
DROP TABLE IF EXISTS customers;
CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    city VARCHAR(60),
    email VARCHAR(120) NULL
);
CREATE TABLE sales (
    sale_id INT PRIMARY KEY,
    customer_id INT,
    product_name VARCHAR(100) NOT NULL,
    category VARCHAR(60),
    quantity INT NOT NULL,
    unit_price DECIMAL(10, 2) NOT NULL,
    sale_date DATE NOT NULL,
    payment_method VARCHAR(30),
    discount DECIMAL(5, 2) NULL,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);
INSERT INTO customers (customer_id, customer_name, city, email)
VALUES (
        1,
        'Ananya Rao',
        'Bengaluru',
        'ananya@example.com'
    ),
    (2, 'Rahul Kumar', 'Mysuru', 'rahul@example.com'),
    (3, 'Sneha Shetty', 'Bengaluru', NULL),
    (
        4,
        'Arjun Nair',
        'Mangaluru',
        'arjun@example.com'
    ),
    (5, 'Priya Das', 'Hubballi', NULL),
    (6, 'Kiran Patel', 'Mysuru', 'kiran@example.com');
INSERT INTO sales (
        sale_id,
        customer_id,
        product_name,
        category,
        quantity,
        unit_price,
        sale_date,
        payment_method,
        discount
    )
VALUES (
        101,
        1,
        'Laptop',
        'Electronics',
        1,
        55000.00,
        '2026-01-10',
        'UPI',
        5.00
    ),
    (
        102,
        2,
        'Wireless Mouse',
        'Accessories',
        2,
        750.00,
        '2026-01-15',
        'Card',
        NULL
    ),
    (
        103,
        3,
        'Office Chair',
        'Furniture',
        1,
        6500.00,
        '2026-02-02',
        'Cash',
        10.00
    ),
    (
        104,
        4,
        'Keyboard',
        'Accessories',
        1,
        1200.00,
        '2026-02-18',
        'UPI',
        NULL
    ),
    (
        105,
        1,
        'Monitor',
        'Electronics',
        2,
        12000.00,
        '2026-03-05',
        'Card',
        7.50
    ),
    (
        106,
        5,
        'Desk',
        'Furniture',
        1,
        8500.00,
        '2026-03-12',
        'Cash',
        NULL
    ),
    (
        107,
        6,
        'Laptop Stand',
        'Accessories',
        3,
        900.00,
        '2026-04-01',
        'UPI',
        5.00
    ),
    (
        108,
        2,
        'Headphones',
        'Electronics',
        1,
        2500.00,
        '2026-04-20',
        'Card',
        NULL
    ),
    (
        109,
        3,
        'Notebook',
        'Stationery',
        5,
        80.00,
        '2026-05-08',
        'Cash',
        NULL
    ),
    (
        110,
        4,
        'Webcam',
        'Electronics',
        1,
        3200.00,
        '2026-05-22',
        'UPI',
        10.00
    );
-- 1. Display all sales records.
SELECT *
FROM sales;
-- 2. Find sales where the payment method is UPI AND quantity is at least 2.
SELECT sale_id,
    product_name,
    quantity,
    payment_method
FROM sales
WHERE payment_method = 'UPI'
    AND quantity >= 2;
-- 3. Find sales made using Cash OR Card.
SELECT sale_id,
    product_name,
    payment_method,
    sale_date
FROM sales
WHERE payment_method = 'Cash'
    OR payment_method = 'Card';
-- 4. Find sales that are NOT in the Electronics category.
SELECT sale_id,
    product_name,
    category
FROM sales
WHERE NOT category = 'Electronics';
-- 5. Find customers whose names start with 'A' (LIKE).
SELECT customer_id,
    customer_name,
    city
FROM customers
WHERE customer_name LIKE 'A%';
-- 6. Find sales belonging to selected categories (IN).
SELECT sale_id,
    product_name,
    category,
    unit_price
FROM sales
WHERE category IN ('Electronics', 'Furniture');
-- 7. Find sales made within the first quarter of 2026 (BETWEEN).
SELECT sale_id,
    product_name,
    sale_date
FROM sales
WHERE sale_date BETWEEN '2026-01-01' AND '2026-03-31';
-- 8. Find customers who have not provided an email address (IS NULL).
SELECT customer_id,
    customer_name,
    city
FROM customers
WHERE email IS NULL;
-- 9. Show each sale with the customer name and calculated total amount.
SELECT s.sale_id,
    c.customer_name,
    s.product_name,
    s.quantity,
    s.unit_price,
    (s.quantity * s.unit_price) AS total_amount
FROM sales AS s
    JOIN customers AS c ON s.customer_id = c.customer_id
ORDER BY s.sale_date;
-- 10. Show total sales value by product category, highest value first.
SELECT category,
    SUM(quantity * unit_price) AS category_sales
FROM sales
GROUP BY category
ORDER BY category_sales DESC;