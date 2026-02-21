/*
===============================================================================
Measures Exploration (Key Metrics)
===============================================================================
Purpose:
    - To calculate aggregated metrics (e.g., totals, averages) for quick insights.
    - To identify overall trends or spot anomalies.

SQL Functions Used:
    - COUNT(), SUM(), AVG()
===============================================================================
*/

-- Find the total sales

select sum(sales_amount) total_sales from gold.fact_sales

-- Find how many items are sold

select sum(quantity) total_items_sold from gold.fact_sales

-- Find the avrage selling price

select avg(price) avg_price from gold.fact_sales

-- Find the total number of orders

select count(distinct order_number) total_orders from gold.fact_sales

-- Find the total number of products

select count(distinct product_key) total_products from gold.dim_products

-- Find the total number of customers

select count(distinct customer_key)as total_customer from gold.dim_customers

-- Find the total number of customers that has placed an order

select count(distinct customer_key)as total_order_placed_by_customer 
from gold.fact_sales;

-- generate a report that shows all key metrics of the business

select 'Total Sales'as measure_name, sum(sales_amount) as  measure_value 
from gold.fact_sales
union all
select 'Total Items'as measure_name, sum(quantity)as measure_value 
from gold.fact_sales
union all
select 'Total Price'as measure_name,avg(price) as measure_value 
from gold.fact_sales
union all
select 'Total Orders'as measure_name,count(distinct order_number)as measure_value 
from gold.fact_sales
union all
select 'Total Products'as measure_name,count(distinct product_key)as measure_value 
from gold.dim_products
union all
select 'Total Customers'as measure_name,count(distinct customer_key)as measure_value 
from gold.dim_customers
union all
select 'Total Customers Placed Order'as measure_name,count(distinct customer_key)as measure_value 
from gold.fact_sales;