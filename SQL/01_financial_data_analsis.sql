-- =========================================
-- PHASE 1: DATABASE CREATION
-- =========================================
create  database financial_analytics;
use financial_analytics;
show tables;



-- =========================================
-- PHASE 1: TABLE CREATION
-- =========================================
SHOW VARIABLES LIKE 'secure_file_priv';

CREATE TABLE orders (
    row_id INT PRIMARY KEY,
    order_id VARCHAR(30),
    order_date VARCHAR(20),
    ship_date VARCHAR(20),
    ship_mode VARCHAR(50),
    customer_id VARCHAR(30),
    customer_name VARCHAR(100),
    segment VARCHAR(50),
    country VARCHAR(100),
    city VARCHAR(100),
    state VARCHAR(100),
    postal_code VARCHAR(20),
    region VARCHAR(50),
    product_id VARCHAR(30),
    category VARCHAR(50),
    sub_category VARCHAR(50),
    product_name VARCHAR(255),
    sales DECIMAL(10,2),
    quantity INT,
    discount DECIMAL(5,2),
    profit DECIMAL(10,2)
);


-- =========================================
-- PHASE 1: DATA IMPORT
-- =========================================

LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/orders.csv'
INTO TABLE orders
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS
(
    row_id,
    order_id,
    order_date,
    ship_date,
    ship_mode,
    customer_id,
    customer_name,
    segment,
    country,
    city,
    state,
    postal_code,
    region,
    product_id,
    category,
    sub_category,
    product_name,
    sales,
    quantity,
    discount,
    profit
);
# stagging to data validation and data conversion
ALTER TABLE orders
ADD COLUMN order_date_new DATE,
ADD COLUMN ship_date_new DATE;

SET SQL_SAFE_UPDATES = 0;

UPDATE orders
SET
    order_date_new = STR_TO_DATE(order_date, '%d-%m-%Y'),
    ship_date_new = STR_TO_DATE(ship_date, '%d-%m-%Y');
    
SELECT COUNT(*) AS failed_dates
FROM orders
WHERE order_date_new IS NULL
   OR ship_date_new IS NULL;
   
# data validation
SELECT COUNT(*) AS total_rows
FROM orders;

SELECT
    row_id,
    COUNT(*) AS duplicate_count
FROM orders
GROUP BY row_id
HAVING COUNT(*) > 1;

SELECT
    order_id,
    COUNT(*) AS order_lines
FROM orders
GROUP BY order_id
HAVING COUNT(*) > 1
LIMIT 10;

...

-- =========================================
-- PHASE 1: DATA VALIDATION
-- =========================================

...
SELECT
    SUM(order_id IS NULL) AS missing_order_id,
    SUM(customer_name IS NULL) AS missing_customer,
    SUM(sales IS NULL) AS missing_sales,
    SUM(profit IS NULL) AS missing_profit,
    SUM(quantity IS NULL) AS missing_quantity
FROM orders;

SELECT *
FROM orders
WHERE ship_date_new < order_date_new;

SELECT *
FROM orders
WHERE discount < 0
   OR discount > 1;
    
SELECT
    MIN(order_date_new) AS first_order,
    MAX(order_date_new) AS last_order
FROM orders;


# stagiing area to clean data
CREATE TABLE orders_clean AS
SELECT
    row_id,
    order_id,
    STR_TO_DATE(order_date, '%d-%m-%Y') AS order_date,
    STR_TO_DATE(ship_date, '%d-%m-%Y') AS ship_date,
    ship_mode,
    customer_id,
    customer_name,
    segment,
    country,
    city,
    state,
    postal_code,
    region,
    product_id,
    category,
    sub_category,
    product_name,
    sales,
    quantity,
    discount,
    profit
FROM orders;

SELECT COUNT(*) AS total_rows
FROM orders_clean;

-- =========================================
-- PHASE 1: TABLE2 CREATION and INSERTION
-- =========================================

CREATE TABLE people (
    regional_manager VARCHAR(100),
    region VARCHAR(50)
);
LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/people.csv'
INTO TABLE people
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS
(
    regional_manager,
    region
);
SELECT * FROM people;

CREATE TABLE returns (
    order_id VARCHAR(30),
    returned VARCHAR(10)
);
LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/returns.csv'
INTO TABLE returns
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS
(
    order_id,
    returned
);
select * from returns limit 10;

