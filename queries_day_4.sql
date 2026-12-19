
CREATE DATABASE IF NOT EXISTS sales_analysis_db;
USE sales_analysis_db;

DROP TABLE IF EXISTS sales;

CREATE TABLE sales (
    sale_id INT PRIMARY KEY,
    salesperson VARCHAR(100) NOT NULL,
    region VARCHAR(50) NOT NULL,
    sales_amount DECIMAL(12,2) NOT NULL,
    sale_date DATE
);

INSERT INTO sales VALUES
(1, 'Ananya', 'North', 12000, '2026-01-05'),
(2, 'Rahul', 'North', 15000, '2026-01-08'),
(3, 'Ananya', 'North', 18000, '2026-01-15'),
(4, 'Priya', 'South', 22000, '2026-01-06'),
(5, 'Kiran', 'South', 17000, '2026-01-10'),
(6, 'Priya', 'South', 19000, '2026-01-18'),
(7, 'Arjun', 'East', 14000, '2026-01-07'),
(8, 'Meera', 'East', 21000, '2026-01-12'),
(9, 'Arjun', 'East', 16000, '2026-01-20'),
(10, 'Divya', 'West', 25000, '2026-01-09'),
(11, 'Rohan', 'West', 13000, '2026-01-14'),
(12, 'Divya', 'West', 20000, '2026-01-22'),
(13, 'Rahul', 'North', 9000, '2026-02-02'),
(14, 'Kiran', 'South', 11000, '2026-02-04'),
(15, 'Meera', 'East', 10000, '2026-02-06');

SELECT * FROM sales;

-- 1. Non-correlated subquery: Above-average sales
SELECT
    sale_id,
    salesperson,
    region,
    sales_amount
FROM sales
WHERE sales_amount > (
    SELECT AVG(sales_amount)
    FROM sales
);

-- 2. Correlated subquery: Top performer per region
SELECT
    s1.region,
    s1.salesperson,
    SUM(s1.sales_amount) AS total_sales
FROM sales s1
GROUP BY s1.region, s1.salesperson
HAVING SUM(s1.sales_amount) >= ALL (
    SELECT SUM(s2.sales_amount)
    FROM sales s2
    WHERE s2.region = s1.region
    GROUP BY s2.salesperson
);

-- 3. Rewrite nested subquery using CTE
WITH average_sales AS (
    SELECT AVG(sales_amount) AS avg_sales
    FROM sales
)
SELECT
    sale_id,
    salesperson,
    region,
    sales_amount
FROM sales
WHERE sales_amount > (
    SELECT avg_sales
    FROM average_sales
);

-- 4. Chain two CTEs
WITH salesperson_totals AS (
    SELECT
        region,
        salesperson,
        SUM(sales_amount) AS total_sales
    FROM sales
    GROUP BY region, salesperson
),
regional_rankings AS (
    SELECT
        region,
        salesperson,
        total_sales,
        RANK() OVER (
            PARTITION BY region
            ORDER BY total_sales DESC
        ) AS sales_rank
    FROM salesperson_totals
)
SELECT
    region,
    salesperson,
    total_sales
FROM regional_rankings
WHERE sales_rank = 1
ORDER BY region, salesperson;
