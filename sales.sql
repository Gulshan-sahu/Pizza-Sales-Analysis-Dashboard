CREATE TABLE sales (
    order_id         VARCHAR(10)    PRIMARY KEY,
    order_date       DATE,
    customer_name    VARCHAR(100),
    customer_segment VARCHAR(50),
    region           VARCHAR(50),
    product_name     VARCHAR(100),
    category         VARCHAR(50),
    unit_price       INT,
    quantity         INT,
    discount_pct     INT,
    total_sales      DECIMAL(10,2),
    cost             DECIMAL(10,2),
    profit           DECIMAL(10,2),
    order_month      INT,
    order_year       INT,
    order_month_name VARCHAR(10)
);



USE shopsmart;
SELECT COUNT(*) FROM sales;

-- Query 1

USE shopsmart;
SELECT 
    COUNT(*)                    AS total_orders,
    ROUND(SUM(total_sales), 2)  AS total_revenue,
    ROUND(SUM(profit), 2)       AS total_profit,
    ROUND(AVG(total_sales), 2)  AS avg_order_value
FROM sales;

-- Query 2

SELECT 
    region,
    COUNT(*)                   AS total_orders,
    ROUND(SUM(total_sales), 2) AS revenue,
    ROUND(SUM(profit), 2)      AS profit
FROM sales
GROUP BY region
ORDER BY revenue DESC;

-- Query 3

SELECT 
    category,
    COUNT(*)                   AS total_orders,
    ROUND(SUM(total_sales), 2) AS revenue,
    ROUND(SUM(profit), 2)      AS profit,
    ROUND(AVG(discount_pct),1) AS avg_discount
FROM sales
GROUP BY category
ORDER BY revenue DESC;

-- Query 4

SELECT 
    order_year,
    order_month,
    order_month_name,
    ROUND(SUM(total_sales), 2) AS monthly_revenue,
    ROUND(SUM(profit), 2)      AS monthly_profit
FROM sales
GROUP BY order_year, order_month, order_month_name
ORDER BY order_year, order_month;

-- Query 5

SELECT 
    product_name,
    COUNT(*)                          AS times_sold,
    ROUND(SUM(total_sales), 2)        AS revenue,
    ROUND(SUM(profit), 2)             AS profit,
    ROUND(SUM(profit) * 100.0 
          / SUM(total_sales), 1)      AS profit_margin_pct
FROM sales
GROUP BY product_name
ORDER BY profit DESC
LIMIT 5;

-- Query 6

SELECT 
    customer_segment,
    COUNT(*)                   AS total_orders,
    ROUND(SUM(total_sales), 2) AS revenue,
    ROUND(AVG(total_sales), 2) AS avg_order_value
FROM sales
GROUP BY customer_segment
ORDER BY revenue DESC;


