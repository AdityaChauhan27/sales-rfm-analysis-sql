USE retail_project;

-- 1. Remove duplicate records
DROP TABLE IF EXISTS sales_clean;
CREATE TABLE sales_clean AS
SELECT DISTINCT order_id, order_date, ship_date, ship_mode, customer_id,
  customer_name, segment, country, city, state, postal_code, region,
  product_id, category, sub_category, product_name, sales
FROM orders;

-- 2. Year-wise sales
SELECT YEAR(order_date) AS saal, ROUND(SUM(sales)) AS total_sales
FROM sales_clean GROUP BY YEAR(order_date) ORDER BY saal;

-- 3. Category-wise sales
SELECT category, ROUND(SUM(sales)) AS total_sales
FROM sales_clean GROUP BY category ORDER BY total_sales DESC;

-- 4. Region-wise sales and orders
SELECT region, ROUND(SUM(sales)) AS total_sales,
       COUNT(DISTINCT order_id) AS total_orders
FROM sales_clean GROUP BY region ORDER BY total_sales DESC;

-- 5. RFM segmentation
CREATE OR REPLACE VIEW rfm_segments AS
WITH rfm AS (
  SELECT customer_id,
    DATEDIFF((SELECT MAX(order_date) FROM sales_clean), MAX(order_date)) AS recency,
    COUNT(DISTINCT order_id) AS frequency,
    SUM(sales) AS monetary
  FROM sales_clean GROUP BY customer_id
), s AS (
  SELECT *,
    NTILE(5) OVER (ORDER BY recency DESC) AS r,
    NTILE(5) OVER (ORDER BY frequency) AS f,
    NTILE(5) OVER (ORDER BY monetary) AS m
  FROM rfm
)
SELECT *,
  CASE
    WHEN r >= 4 AND f >= 4 AND m >= 4 THEN 'Champions'
    WHEN r <= 2 AND f >= 3 AND m >= 3 THEN 'At Risk'
    WHEN r >= 4 AND f <= 2 THEN 'New / Occasional'
    WHEN r <= 2 AND f <= 2 THEN 'Lost'
    ELSE 'Regular'
  END AS segment
FROM s;

SELECT segment, COUNT(*) AS customers, ROUND(SUM(monetary)) AS total_sales
FROM rfm_segments GROUP BY segment ORDER BY total_sales DESC;
