/*
===============================================================================
Ranking Analysis
===============================================================================
Purpose:
    - To rank items (e.g., products, customers) based on performance or other metrics.
    - To identify top performers or laggards.

SQL Functions Used:
    - Window Ranking Functions: RANK(), DENSE_RANK(), ROW_NUMBER(), TOP
    - Clauses: GROUP BY, ORDER BY
===============================================================================
*/

-- Which 5 product genarate the highest revenue?
-- Simple Ranking

select 
	top 5  dp.product_name,
	sum(fs.sales_amount) as total_revenue
from gold.fact_sales as fs 
left join gold.dim_products as dp 
on		fs.product_key = dp.product_key 
group by  dp.product_name order by total_revenue desc;


-- Complex but Flexibly Ranking Using Window Functions
select * from
(
	select dp.product_name, 
		sum(fs.sales_amount) as total_revenue,
		ROW_NUMBER() over (order by sum(fs.sales_amount) desc) as ranking 
	from gold.fact_sales as fs 
	left join gold.dim_products as dp 
	on		fs.product_key = dp.product_key 
	group by  dp.product_name
) as t
where ranking <=5;



-- What are the worst performing products in team of sales?

select 
	top 5  dp.product_name, 
	sum(fs.sales_amount) as total_revenue
from gold.fact_sales as fs
left join gold.dim_products as dp
on		fs.product_key = dp.product_key
group by  dp.product_name order by total_revenue asc;


---by using window fuction
select * from(
	select 
		dp. product_name,
		sum(fs.sales_amount) as total_revenue,
		rank() over (order by sum(fs.sales_amount) asc) as ranking
	from gold.fact_sales as fs
	left join gold.dim_products as dp
	on			fs.product_key = dp.product_key 
	group by dp.product_name
) as y
where ranking <= 5;


-- Find the Top- 10 customers who generated the highest revenue and 3 customers with the fewest orders placed
select * from (
	select 
		dc.first_name , 
		dc.last_name,
		sum(fs.sales_amount) as total_revenue,
		rank() over (order by sum(fs.sales_amount) desc) as ranking
	from gold.fact_sales as fs
	left join gold.dim_customers as dc
	on		fs.customer_key = dc.customer_key 
	group by dc.first_name , dc.last_name
) as T
where ranking <=10;