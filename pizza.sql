select * from pizza_sales

select sum(total_price) as Total_Revenue from pizza_sales

select sum(total_price) / count(distinct order_id) as Avg_Order_Values from pizza_sales

select  sum(quantity) as Total_Pizza_Sold from pizza_sales

SELECT COUNT(DISTINCT order_id) AS Total_Orders FROM pizza_sales

select cast(cast(sum(quantity) as decimal(10,2)) / cast(count(distinct order_id) as decimal(10,2)) as decimal(10,2)) 
as Avg_Pizzas_per_order
from pizza_sales


-- Daily Trends
select * from pizza_sales

SELECT 
    DATENAME(DW, CAST(order_date AS DATE)) AS order_day, 
    COUNT(DISTINCT order_id) AS Total_orders
FROM pizza_sales
GROUP BY DATENAME(DW, CAST(order_date AS DATE))

-- Hourly trend for orders
SELECT 
    HOUR(order_time) AS order_hours, 
    COUNT(DISTINCT order_id) AS total_orders
FROM pizza_sales
GROUP BY HOUR(order_time)
ORDER BY HOUR(order_time);

-- % of Sales by Pizza Category
SELECT pizza_category, CAST(SUM(total_price) AS DECIMAL(10,2)) as total_revenue,
CAST(SUM(total_price) * 100 / (SELECT SUM(total_price) from pizza_sales) AS DECIMAL(10,2)) AS PCT
FROM pizza_sales
GROUP BY pizza_category

-- % of sales by pizza size
SELECT pizza_size, CAST(SUM(total_price) AS DECIMAL(10,2)) as total_revenue,
CAST(SUM(total_price) * 100 / (SELECT SUM(total_price) from pizza_sales) AS DECIMAL(10,2)) AS PCT
FROM pizza_sales
GROUP BY pizza_size
ORDER BY pizza_size

-- Top 5 Best seller by Total Pizza Sold 

SELECT pizza_name, SUM(quantity) AS Total_Pizza_Sold
FROM pizza_sales 
GROUP BY pizza_name
ORDER BY Total_Pizza_Sold DESC
LIMIT 5; 

-- Total Pizzas Sold by Pizza Category
SELECT pizza_category, SUM(quantity) as Total_Quantity_Sold
FROM pizza_sales
WHERE MONTH(order_date) = 2
GROUP BY pizza_category
ORDER BY Total_Quantity_Sold DESC


