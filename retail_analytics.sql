-- RETAIL SALES & BUSINESS PERFORMANCE ANALYSIS.
-- PHASE 1: Database and table creation
CREATE DATABASE retail_analytics;
USE retail_analytics;
CREATE TABLE customers (customer_id INT PRIMARY KEY, customer_name VARCHAR(100), city VARCHAR(50), region VARCHAR(50));
CREATE TABLE products (product_id INT PRIMARY KEY, product_name VARCHAR(100), category VARCHAR(50), cost_price DECIMAL(10,2), selling_price DECIMAL(10,2));
CREATE TABLE orders (order_id INT PRIMARY KEY, customer_id INT, order_date DATE, order_status VARCHAR(30), FOREIGN KEY(customer_id) REFERENCES customers(customer_id));
CREATE TABLE order_items (item_id INT PRIMARY KEY, order_id INT, product_id INT, quantity INT, unit_price DECIMAL(10,2), unit_cost DECIMAL(10,2), FOREIGN KEY(order_id) REFERENCES orders(order_id), FOREIGN KEY(product_id) REFERENCES products(product_id));

-- PHASE 2: Original sample data

INSERT INTO customers (customer_id, customer_name, city, region) VALUES
(1, 'Rahul Sharma', 'Mumbai', 'West'),
(2, 'Priya Patel', 'Ahmedabad', 'West'),
(3, 'Aman Verma', 'Delhi', 'North'),
(4, 'Neha Singh', 'Lucknow', 'North'),
(5, 'Rohit Kumar', 'Bangalore', 'South'),
(6, 'Sneha Reddy', 'Hyderabad', 'South'),
(7, 'Karan Das', 'Kolkata', 'East'),
(8, 'Anjali Mehta', 'Pune', 'West'),
(9, 'Vikram Roy', 'Bhubaneswar', 'East'),
(10, 'Pooja Shah', NULL, NULL);

INSERT INTO products (product_id, product_name, category, cost_price, selling_price) VALUES
(101, 'Laptop', 'Electronics', 35000, 45000),
(102, 'Smartphone', 'Electronics', 12000, 18000),
(103, 'Headphones', 'Electronics', 800, 1500),
(104, 'Smartwatch', 'Electronics', 2000, 3500),
(105, 'Office Chair', 'Furniture', 3000, 5000),
(106, 'Study Table', 'Furniture', 4000, 6500),
(107, 'T-Shirt', 'Clothing', 300, 700),
(108, 'Jeans', 'Clothing', 600, 1200),
(109, 'Shoes', 'Footwear', 1000, 2200),
(110, 'Sandals', 'Footwear', 400, 900);

INSERT INTO orders (order_id, customer_id, order_date, order_status) VALUES
(1001, 1, '2026-01-05', 'Completed'),
(1002, 2, '2026-01-10', 'Completed'),
(1003, 3, '2026-01-15', 'Completed'),
(1004, 4, '2026-01-20', 'Cancelled'),
(1005, 5, '2026-02-02', 'Completed'),
(1006, 6, '2026-02-08', 'Completed'),
(1007, 7, '2026-02-14', 'Completed'),
(1008, 1, '2026-02-22', 'Completed'),
(1009, 8, '2026-03-03', 'Completed'),
(1010, 9, '2026-03-10', 'Cancelled'),
(1011, 2, '2026-03-15', 'Completed'),
(1012, 3, '2026-03-25', 'Completed'),
(1013, 5, '2026-04-04', 'Completed'),
(1014, 6, '2026-04-12', 'Completed'),
(1015, 7, '2026-04-20', 'Pending'),
(1016, 8, '2026-05-05', 'Completed'),
(1017, 1, '2026-05-14', 'Completed'),
(1018, 9, '2026-05-25', 'Completed'),
(1019, 4, '2026-06-10', 'Completed'),
(1020, 2, '2026-06-20', 'Completed');

INSERT INTO order_items (item_id, order_id, product_id, quantity, unit_price, unit_cost) VALUES
(1, 1001, 101, 1, 45000, 35000),
(2, 1001, 103, 2, 1500, 800),
(3, 1002, 102, 1, 18000, 12000),
(4, 1003, 105, 2, 5000, 3000),
(5, 1003, 106, 1, 6500, 4000),
(6, 1004, 104, 1, 3500, 2000),
(7, 1005, 107, 3, 700, 300),
(8, 1005, 108, 2, 1200, 600),
(9, 1006, 109, 2, 2200, 1000),
(10, 1007, 103, 3, 1500, 800),
(11, 1008, 102, 2, 18000, 12000),
(12, 1008, 104, 1, 3500, 2000),
(13, 1009, 105, 1, 5000, 3000),
(14, 1009, 106, 2, 6500, 4000),
(15, 1010, 101, 1, 45000, 35000),
(16, 1011, 107, 5, 700, 300),
(17, 1012, 108, 3, 1200, 600),
(18, 1012, 109, 1, 2200, 1000),
(19, 1013, 101, 2, 45000, 35000),
(20, 1014, 102, 1, 18000, 12000),
(21, 1014, 103, 2, 1500, 800),
(22, 1015, 106, 1, 6500, 4000),
(23, 1016, 104, 3, 3500, 2000),
(24, 1016, 107, 4, 700, 300),
(25, 1017, 101, 1, 45000, 35000),
(26, 1017, 109, 2, 2200, 1000),
(27, 1018, 105, 3, 5000, 3000),
(28, 1019, 108, 4, 1200, 600),
(29, 1020, 102, 2, 18000, 12000),
(30, 1020, 103, 3, 1500, 800);

-- PHASE 3: Data cleaning and validation (read-only)
-- IS NULL finds missing values; COALESCE displays a replacement without changing stored data.
-- GROUP BY creates groups; HAVING filters groups after aggregation.
SELECT * FROM customers WHERE city IS NULL OR region IS NULL;
SELECT customer_name, COALESCE(city,'Unknown') AS city, COALESCE(region,'Unknown') AS region FROM customers;
SELECT customer_name, COUNT(*) AS occurrences FROM customers GROUP BY customer_name HAVING COUNT(*) > 1;
SELECT * FROM order_items WHERE quantity <= 0 OR quantity IS NULL;
SELECT * FROM products WHERE selling_price < cost_price;
SELECT DISTINCT order_status FROM orders;
-- PHASE 4: Exploratory data analysis
-- COUNT counts rows; SUM adds values; ORDER BY DESC sorts highest first.
-- Total quantity includes all statuses: 62 units.
SELECT COUNT(*) AS total_customers FROM customers;
SELECT category, COUNT(*) AS total_products FROM products GROUP BY category;
SELECT order_status, COUNT(*) AS total_orders FROM orders GROUP BY order_status;
SELECT product_name, selling_price AS expensive_product FROM products ORDER BY selling_price DESC LIMIT 1;
SELECT SUM(quantity) AS total_quantity FROM order_items;
SELECT COALESCE(region,'Unknown') AS customer_region, COUNT(*) AS total_customers FROM customers GROUP BY COALESCE(region,'Unknown');

-- Reusable view for completed orders only
-- A VIEW is a saved SELECT query, not a new copy of the data.
-- Each row represents one completed order item. JOIN connects matching IDs.
-- Revenue = quantity * unit_price; cost = quantity * unit_cost.
-- Profit = revenue - cost. Cancelled and pending orders are excluded.
CREATE OR REPLACE VIEW completed_sales AS
SELECT o.order_id,o.order_date,o.customer_id,c.customer_name,COALESCE(c.region,'Unknown') AS region,p.product_id,p.product_name,p.category,i.quantity,i.quantity*i.unit_price AS revenue,i.quantity*i.unit_cost AS cost,i.quantity*(i.unit_price-i.unit_cost) AS profit
FROM orders o JOIN order_items i ON o.order_id=i.order_id JOIN products p ON p.product_id=i.product_id JOIN customers c ON c.customer_id=o.customer_id WHERE o.order_status='Completed';
-- PHASE 5: Business analysis
-- 1 Total revenue
SELECT SUM(revenue) AS total_revenue FROM completed_sales;
-- 2 Total cost
SELECT SUM(cost) AS total_cost FROM completed_sales;
-- 3 Gross profit
SELECT SUM(profit) AS gross_profit FROM completed_sales;
-- 4 Gross margin: total profit / total revenue * 100 (not sum of individual margins).
-- NULLIF prevents division by zero; ROUND keeps two decimal places.
SELECT ROUND(100*SUM(profit)/NULLIF(SUM(revenue),0),2) AS profit_margin FROM completed_sales;
-- 5 Category revenue
SELECT category,SUM(revenue) AS total_revenue FROM completed_sales GROUP BY category ORDER BY total_revenue DESC;
-- 6 Category profit
SELECT category,SUM(profit) AS total_profit FROM completed_sales GROUP BY category ORDER BY total_profit DESC;
-- 7 Product revenue
SELECT product_name,SUM(revenue) AS total_revenue FROM completed_sales GROUP BY product_id,product_name ORDER BY total_revenue DESC;
-- 8 Best selling products by units
SELECT product_name,SUM(quantity) AS units_sold FROM completed_sales GROUP BY product_id,product_name ORDER BY units_sold DESC;
-- 9 Top five customers by spending
SELECT customer_name,SUM(revenue) AS spending FROM completed_sales GROUP BY customer_id,customer_name ORDER BY spending DESC,customer_id LIMIT 5;
-- 10 Regional revenue
SELECT region,SUM(revenue) AS total_revenue FROM completed_sales GROUP BY region ORDER BY total_revenue DESC;
-- 11 Monthly revenue
SELECT DATE_FORMAT(order_date,'%Y-%m') AS sales_month,SUM(revenue) AS total_revenue FROM completed_sales GROUP BY sales_month ORDER BY sales_month;
-- 12 Monthly profit
SELECT DATE_FORMAT(order_date,'%Y-%m') AS sales_month,SUM(profit) AS total_profit FROM completed_sales GROUP BY sales_month ORDER BY sales_month;
-- 13 Completed order count
SELECT COUNT(*) AS completed_orders FROM orders WHERE order_status='Completed';
-- 14 Average completed order value (orders with items)
-- DISTINCT avoids counting an order twice when it contains multiple items.
SELECT ROUND(SUM(revenue)/NULLIF(COUNT(DISTINCT order_id),0),2) AS average_order_value FROM completed_sales;
-- 15 Cancellation rate
SELECT ROUND(100*SUM(CASE WHEN order_status='Cancelled' THEN 1 ELSE 0 END)/NULLIF(COUNT(*),0),2) AS cancellation_rate FROM orders;
-- 16 Repeat customers
SELECT c.customer_name,COUNT(*) AS completed_orders FROM orders o JOIN customers c ON c.customer_id=o.customer_id WHERE o.order_status='Completed' GROUP BY c.customer_id,c.customer_name HAVING COUNT(*)>1 ORDER BY completed_orders DESC;
-- 17 Customers without completed orders
SELECT c.customer_id,c.customer_name FROM customers c WHERE NOT EXISTS (SELECT 1 FROM orders o WHERE o.customer_id=c.customer_id AND o.order_status='Completed');
-- 18 Products without completed sales
SELECT p.product_id,p.product_name FROM products p WHERE NOT EXISTS (SELECT 1 FROM completed_sales s WHERE s.product_id=p.product_id);
-- 19 Category gross margin
SELECT category,ROUND(100*SUM(profit)/NULLIF(SUM(revenue),0),2) AS margin_pct FROM completed_sales GROUP BY category ORDER BY margin_pct DESC;
-- 20 Revenue contribution by category
SELECT category,SUM(revenue) AS revenue,ROUND(100*SUM(revenue)/NULLIF((SELECT SUM(revenue) FROM completed_sales),0),2) AS contribution_pct FROM completed_sales GROUP BY category ORDER BY revenue DESC;
-- PHASE 6: Advanced analysis
-- WITH creates a CTE: a named temporary query result used by the next SELECT.
-- DENSE_RANK ranks values without gaps; PARTITION BY restarts ranking for each category.
-- LAG reads the previous row; OVER defines the order of the calculation.
-- CASE assigns labels based on conditions; LEFT JOIN keeps customers without purchases.
-- Product revenue ranking within categories
WITH totals AS (SELECT category,product_id,product_name,SUM(revenue) AS revenue FROM completed_sales GROUP BY category,product_id,product_name)
SELECT *,DENSE_RANK() OVER(PARTITION BY category ORDER BY revenue DESC) AS category_rank FROM totals ORDER BY category,category_rank;
-- Monthly growth; first month has no comparison. Assumes consecutive months in sample.
WITH monthly AS (SELECT DATE_FORMAT(order_date,'%Y-%m') AS sales_month,SUM(revenue) AS revenue FROM completed_sales GROUP BY sales_month), previous AS (SELECT *,LAG(revenue) OVER(ORDER BY sales_month) AS previous_revenue FROM monthly)
SELECT *,ROUND(100*(revenue-previous_revenue)/NULLIF(previous_revenue,0),2) AS growth_pct FROM previous ORDER BY sales_month;
-- Running revenue
WITH monthly AS (SELECT DATE_FORMAT(order_date,'%Y-%m') AS sales_month,SUM(revenue) AS revenue FROM completed_sales GROUP BY sales_month)
SELECT *,SUM(revenue) OVER(ORDER BY sales_month ROWS UNBOUNDED PRECEDING) AS cumulative_revenue FROM monthly;
-- Customer segmentation (illustrative thresholds)
WITH spending AS (SELECT customer_id,SUM(revenue) AS revenue FROM completed_sales GROUP BY customer_id)
SELECT c.customer_name,COALESCE(s.revenue,0) AS spending,CASE WHEN s.revenue>=50000 THEN 'High value' WHEN s.revenue>=15000 THEN 'Medium value' WHEN s.revenue>0 THEN 'Low value' ELSE 'No completed purchases' END AS segment FROM customers c LEFT JOIN spending s ON c.customer_id=s.customer_id ORDER BY spending DESC;
-- Top revenue product in each category, retaining ties
WITH totals AS (SELECT category,product_name,product_id,SUM(revenue) AS revenue FROM completed_sales GROUP BY category,product_name,product_id), ranked AS (SELECT *,DENSE_RANK() OVER(PARTITION BY category ORDER BY revenue DESC) AS rnk FROM totals)
SELECT category,product_name,revenue FROM ranked WHERE rnk=1;

-- PHASE 7: Business insights (expected for original sample only)
-- Revenue: INR 396700; cost: INR 272000; gross profit: INR 124700.
-- Gross margin: 31.43%; completed orders: 17.
-- Cancellation rate: 10%; investigate cancellation reasons before acting.
-- Review category revenue and margins together; monitor inventory for unsold products.


