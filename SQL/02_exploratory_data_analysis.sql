
/*=========================================================
 Project : Enterprise Financial Analytics Dashboard
 Phase   : 2 - Exploratory Data Analysis (EDA)
 Author  : Ravi Teja
 Database: financial_analytics
=========================================================*/

use financial_analytics;
show tables;
select * from orders_clean limit 5;

/*=========================================================
 Executive KPI Analysis
=========================================================*/
-- how much revenue you generate --
select round(sum(sales),2) as total_revenue from orders_clean;

-- how much profit you generated  --
select  round(sum(profit),2) as total_profit from orders_clean;

-- how much profit margin we got --
select round(sum(profit) / sum(sales) *100,2) as profit_margin_precentage from orders_clean;

-- how many orders to customers placed --
select count(distinct(order_id)) as total_orders from orders_clean;

-- total number of customers --
select count(distinct(customer_id)) as total_customers from orders_clean;

-- average order_value--
select round(sum(profit) / count(distinct order_id ), 2) as average_order_value from orders_clean;

--  Executive Dashboard KPIs
SELECT
    ROUND(SUM(sales),2) AS total_revenue,
    ROUND(SUM(profit),2) AS total_profit,
    ROUND((SUM(profit)/SUM(sales))*100,2) AS gross_profit_margin,
    COUNT(DISTINCT order_id) AS total_orders,
    COUNT(DISTINCT customer_id) AS total_customers,
    ROUND(SUM(sales)/COUNT(DISTINCT order_id),2) AS average_order_value
FROM orders_clean;
/*=========================================================
 2 . Executive KPI Analysis on category and subcategory
=========================================================*/
-- Which product categories generate the highest revenue?
select category, round(sum(sales),2)  as total_sales from orders_clean group by category order by total_sales desc ;

-- Which product categories generate the highest profit?
select category, round(sum(profit),2)  as total_profit from  orders_clean group by category order by total_profit desc ;

-- Which product categories generate the highest profit margin
select category,round(SUM(sales),2) AS total_sales,
 round(SUM(profit),2) AS total_profit,
 round(sum(profit)/sum(sales)*100,2)  as total_profit_margin
 from  orders_clean group by category order by total_profit_margin desc ;
 
 SELECT
    sub_category,
    ROUND(SUM(sales),2) AS total_sales,
    ROUND(SUM(profit),2) AS total_profit,
    ROUND((SUM(profit)/SUM(sales))*100,2) AS profit_margin_percent
FROM orders_clean
GROUP BY sub_category
ORDER BY profit_margin_percent DESC;
 
 
 -- Which Sub-Categories are Loss Making? --
 SELECT
    sub_category,
    ROUND(SUM(sales),2) AS total_sales,
    ROUND(SUM(profit),2) AS total_profit
FROM orders_clean
GROUP BY sub_category
HAVING SUM(profit) < 0
ORDER BY total_profit;


-- reginol manager performmance --
SELECT
    p.regional_manager,
    o.region,
    ROUND(SUM(o.sales),2) AS total_revenue,
    ROUND(SUM(o.profit),2) AS total_profit
FROM orders_clean o
JOIN people p
ON o.region = p.region
GROUP BY
    p.regional_manager,
    o.region
ORDER BY total_profit DESC;

-- ==========================================================
-- SECTION 3 : REGIONAL ANALYSIS
-- ==========================================================

-- Revenue by Region
SELECT
    region,
    ROUND(SUM(sales),2) AS total_revenue
FROM orders_clean
GROUP BY region
ORDER BY total_revenue DESC;

-- Profit by Region
SELECT
    region,
    ROUND(SUM(profit),2) AS total_profit
FROM orders_clean
GROUP BY region
ORDER BY total_profit DESC;

-- Profit Margin by Region
SELECT
    region,
    ROUND(SUM(sales),2) AS revenue,
    ROUND(SUM(profit),2) AS profit,
    ROUND((SUM(profit)/SUM(sales))*100,2) AS profit_margin
FROM orders_clean
GROUP BY region
ORDER BY profit_margin DESC;

-- Regional Manager Performance
SELECT
    p.regional_manager,
    o.region,
    ROUND(SUM(o.sales),2) AS total_revenue,
    ROUND(SUM(o.profit),2) AS total_profit
FROM orders_clean o
JOIN people p
ON o.region = p.region
GROUP BY p.regional_manager, o.region
ORDER BY total_profit DESC;

-- Average Order Value by Region
SELECT
    region,
    ROUND(SUM(sales)/COUNT(DISTINCT order_id),2) AS average_order_value
FROM orders_clean
GROUP BY region
ORDER BY average_order_value DESC;

-- Top 5 Cities by Revenue
SELECT
    city,
    ROUND(SUM(sales),2) AS total_sales
FROM orders_clean
GROUP BY city
ORDER BY total_sales DESC
LIMIT 5;

-- Top 5 States by Profit
SELECT
    state,
    ROUND(SUM(profit),2) AS total_profit
FROM orders_clean
GROUP BY state
ORDER BY total_profit DESC
LIMIT 5;

-- Bottom 10 States by Profit
SELECT
    state,
    ROUND(SUM(profit),2) AS total_profit
FROM orders_clean
GROUP BY state
ORDER BY total_profit
LIMIT 10;

-- ==========================================================
-- SECTION 4 : CUSTOMER ANALYSIS
-- ==========================================================

-- Top 10 Customers by Revenue
SELECT
    customer_name,
    ROUND(SUM(sales),2) AS total_sales
FROM orders_clean
GROUP BY customer_name
ORDER BY total_sales DESC
LIMIT 10;

-- Top 10 Customers by Profit
SELECT
    customer_name,
    ROUND(SUM(profit),2) AS total_profit
FROM orders_clean
GROUP BY customer_name
ORDER BY total_profit DESC
LIMIT 10;

-- Number of Orders per Customer
SELECT
    customer_name,
    COUNT(DISTINCT order_id) AS total_orders
FROM orders_clean
GROUP BY customer_name
ORDER BY total_orders DESC;

-- Customer Lifetime Value (Revenue)
SELECT
    customer_id,
    customer_name,
    ROUND(SUM(sales),2) AS customer_lifetime_value
FROM orders_clean
GROUP BY customer_id, customer_name
ORDER BY customer_lifetime_value DESC;

-- Average Spend Per Customer
SELECT
    customer_name,
    ROUND(AVG(sales),2) AS average_purchase
FROM orders_clean
GROUP BY customer_name
ORDER BY average_purchase DESC;

-- Revenue by Customer Segment
SELECT
    segment,
    ROUND(SUM(sales),2) AS total_sales,
    ROUND(SUM(profit),2) AS total_profit
FROM orders_clean
GROUP BY segment
ORDER BY total_sales DESC;

-- ==========================================================
-- SECTION 5 : PRODUCT ANALYSIS
-- ==========================================================

-- Top 10 Products by Revenue
SELECT
    product_name,
    ROUND(SUM(sales),2) AS total_sales
FROM orders_clean
GROUP BY product_name
ORDER BY total_sales DESC
LIMIT 10;

-- Top 10 Products by Profit
SELECT
    product_name,
    ROUND(SUM(profit),2) AS total_profit
FROM orders_clean
GROUP BY product_name
ORDER BY total_profit DESC
LIMIT 10;

-- Least Profitable Products
SELECT
    product_name,
    ROUND(SUM(profit),2) AS total_profit
FROM orders_clean
GROUP BY product_name
ORDER BY total_profit
LIMIT 10;

-- Highest Discounted Products
SELECT
    product_name,
    ROUND(AVG(discount)*100,2) AS average_discount_percent
FROM orders_clean
GROUP BY product_name
ORDER BY average_discount_percent DESC
LIMIT 10;

-- Impact of Discount on Profit
SELECT
    discount,
    ROUND(SUM(sales),2) AS total_sales,
    ROUND(SUM(profit),2) AS total_profit
FROM orders_clean
GROUP BY discount
ORDER BY discount;

-- Product Sales Performance
SELECT
    product_name,
    SUM(quantity) AS total_quantity,
    ROUND(SUM(sales),2) AS total_sales,
    ROUND(SUM(profit),2) AS total_profit
FROM orders_clean
GROUP BY product_name
ORDER BY total_sales DESC;


-- ==========================================================
-- SECTION 6 : TIME SERIES ANALYSIS
-- ==========================================================
-- Monthly Revenue Trend
Select 
      YEAR(order_date) as year,
      MONTH(order_date) as month,
      round(sum(sales),2) as total_revenue
	from orders_clean
    group by
    YEAR(order_date),
    MONTH(order_date)
    order by
    YEAR(order_date),
    MONTH(order_date);
    
    -- Quarterly Sales
    SELECT
    YEAR(order_date) AS year,
    QUARTER(order_date) AS quarter,
    ROUND(SUM(sales),2) AS total_sales
FROM orders_clean
GROUP BY
    YEAR(order_date),
    QUARTER(order_date)
ORDER BY
    year desc,
    quarter;
    
      

