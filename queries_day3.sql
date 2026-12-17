CREATE DATABASE IF NOT EXISTS sales_kpi_practice;
USE sales_kpi_practice;

DROP TABLE IF EXISTS sales;

CREATE TABLE sales (
    sale_id INT PRIMARY KEY,
    sale_date DATE NOT NULL,
    region VARCHAR(50) NOT NULL,
    category VARCHAR(50) NOT NULL,
    product_name VARCHAR(100) NOT NULL,
    quantity INT NOT NULL,
    unit_price DECIMAL(10,2) NOT NULL,
    sales_amount DECIMAL(12,2) NOT NULL
);

INSERT INTO sales VALUES
(1,'2026-01-05','South','Electronics','Laptop',2,50000,100000),
(2,'2026-01-12','North','Furniture','Office Chair',5,6000,30000),
(3,'2026-01-20','South','Accessories','Mouse',10,500,5000),
(4,'2026-02-03','West','Electronics','Monitor',4,12000,48000),
(5,'2026-02-14','East','Furniture','Desk',3,9000,27000),
(6,'2026-02-22','North','Electronics','Keyboard',8,1500,12000),
(7,'2026-03-02','South','Furniture','Table',2,15000,30000),
(8,'2026-03-11','West','Accessories','Headphones',6,2000,12000),
(9,'2026-03-19','East','Electronics','Tablet',3,18000,54000),
(10,'2026-04-07','North','Accessories','Webcam',7,2500,17500),
(11,'2026-04-16','South','Electronics','Phone',3,25000,75000),
(12,'2026-04-25','West','Furniture','Bookshelf',2,8000,16000),
(13,'2026-05-04','East','Accessories','USB Hub',12,800,9600),
(14,'2026-05-15','North','Furniture','Study Desk',2,11000,22000),
(15,'2026-05-23','South','Electronics','Smart TV',1,40000,40000);

-- QUERY 1: COUNT - total number of transactions.
SELECT COUNT(*) AS total_transactions FROM sales;

-- QUERY 2: SUM - total sales revenue.
SELECT SUM(sales_amount) AS total_revenue FROM sales;

-- QUERY 3: AVG - average transaction value.
SELECT AVG(sales_amount) AS average_sale_value FROM sales;

-- QUERY 4: MAX - highest individual sale.
SELECT MAX(sales_amount) AS highest_sale FROM sales;

-- QUERY 5: MIN - lowest individual sale.
SELECT MIN(sales_amount) AS lowest_sale FROM sales;

-- QUERY 6: GROUP BY region - regional KPIs.
SELECT region, COUNT(*) AS total_orders,
       SUM(sales_amount) AS total_revenue,
       AVG(sales_amount) AS average_order_value
FROM sales
GROUP BY region
ORDER BY total_revenue DESC;

-- QUERY 7: GROUP BY category - category KPIs.
SELECT category, COUNT(*) AS total_orders,
       SUM(quantity) AS units_sold,
       SUM(sales_amount) AS total_revenue
FROM sales
GROUP BY category
ORDER BY total_revenue DESC;

-- QUERY 8: GROUP BY month - monthly KPIs.
SELECT DATE_FORMAT(sale_date, '%Y-%m') AS sales_month,
       COUNT(*) AS total_orders,
       SUM(sales_amount) AS monthly_revenue,
       AVG(sales_amount) AS average_order_value
FROM sales
GROUP BY DATE_FORMAT(sale_date, '%Y-%m')
ORDER BY sales_month;

-- HAVING: regions whose total revenue exceeds 100000.
SELECT region, SUM(sales_amount) AS total_revenue
FROM sales
GROUP BY region
HAVING SUM(sales_amount) > 100000
ORDER BY total_revenue DESC;

-- HAVING: categories with at least 4 transactions.
SELECT category, COUNT(*) AS total_transactions
FROM sales
GROUP BY category
HAVING COUNT(*) >= 4
ORDER BY total_transactions DESC;

-- WINDOW FUNCTION: running total of sales within each region.
SELECT sale_id, sale_date, region, sales_amount,
       SUM(sales_amount) OVER (
           PARTITION BY region
           ORDER BY sale_date, sale_id
           ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
       ) AS running_region_sales
FROM sales
ORDER BY region, sale_date, sale_id;
