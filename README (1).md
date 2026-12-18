# Customer Sales & RFM Analysis (MySQL + Power BI)

## Objective
Find sales trends and identify the most valuable and at-risk customers, then present the results in an interactive dashboard.

## Dataset
Superstore Sales data from Kaggle (`train.csv`): 9,800 records, 793 customers, 2015-2018.

## Tools
MySQL 8, MySQL Workbench, Power BI Desktop (Power Query, DAX)

## Steps
1. Loaded the data into an `orders` table.
2. Removed 1 duplicate record.
3. Analysed sales by year, category and region.
4. Segmented customers with RFM analysis (CTEs and `NTILE`).
5. Built a 3-page Power BI dashboard with DAX measures (Total Sales, Orders, Customers, Average Order Value, YoY %).

## Key Insights
- Sales fell 4% in 2016, then grew in 2017 and 2018 (about 51% growth from 2015 to 2018).
- Technology is the largest category (37% of sales).
- West leads with 31% of sales; South is lowest at 17%.
- 104 Champions (13% of customers) generate 24% of sales.
- 92 At Risk customers account for 18% of sales.

## Recommendations
- Reward Champions with a loyalty programme.
- Run win-back offers for At Risk customers.
- Focus on acquiring more customers in the South region.

## Dashboard

**Overview**

![Overview](dashboard_overview.png)

**Customers (RFM)**

![Customers](dashboard_customers.png)

**Products & Region**

![Products and Region](dashboard_products_region.png)

## Files
- `rfm_analysis.sql`: all SQL queries
- `sales_dashboard.pbix`: Power BI dashboard (open with Power BI Desktop)
