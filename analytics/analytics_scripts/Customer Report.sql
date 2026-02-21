/*
===============================================================================
Customer Report
===============================================================================
Purpose:
    - This report consolidates key customer metrics and behaviors

Highlights:
    1. Gathers essential fields such as names, ages, and transaction details.
	2. Segments customers into categories (VIP, Regular, New) and age groups.
    3. Aggregates customer-level metrics:
	   - total orders
	   - total sales
	   - total quantity purchased
	   - total products
	   - lifespan (in months)
    4. Calculates valuable KPIs:
	    - recency (months since last order)
		- average order value
		- average monthly spend
===============================================================================
*/

-- =============================================================================
-- Create Report: gold.report_customers
-- =============================================================================

-- this will drop the view if it exist and create it again to get the latest data and structure of the view

IF OBJECT_ID('gold.report_customer', 'V') IS NOT NULL 
	DROP VIEW gold.report_customer;
GO
--- ** creating a view of the customer report it will store in data warehouse

CREATE VIEW gold.report_customer AS

	-- ** First query is base query in that we join fact and customer table
	-- **  to get those coloums which we use to get insides
with base_query as
( 
	select 
		f.order_number,
		f.customer_key,
		f.product_key,
		f.order_date,
		f.sales_amount,
		f.quantity,
		c.customer_id,
		c.customer_number,
		c.country,
		concat(first_name, ' ', last_name) as customer_name,
		datediff(year, birthdate, GETDATE())  as age
	from gold.fact_sales as f
	left join gold.dim_customers as c
	on		f.customer_key = c.customer_key
	where f.order_date is not null
),

		--** The second_query is for aggregate the all mesures group by customer 

customer_aggregations as
(
	select 
		customer_key,
		customer_number,
		customer_name,
		age,
		count(distinct order_date) as total_orders,
		sum(sales_amount) as total_spends,
		sum(quantity) as total_quantity,
		count(distinct product_key) as total_products,
		max(order_date) as last_order_date,
		datediff( month, min(order_date),max(order_date)) as lifespan_in_month
	from base_query
	group by customer_key, customer_number, customer_name,age
)
		--** this last query is to get the main key performance indicator of customers
select
	customer_key,
	customer_number,
	customer_name,
	age,
	case 
		when age < 20 then 'Under 20'
		when age between 20 and 29 then '20-29'
		when age between 30 and 39 then '30-39'
		when age between 40 and 49 then '40-49'
		when age between 50 and 59 then '50-59'
		when age between 60 and 69 then '60-69'
		when age between 70 and 79 then '70-79'
		when age between 80 and 89 then '80-89'
		when age between 90 and 99 then '90-99'
		else 'above 100'
	end as customer_age_group,
	datediff(month,last_order_date,getdate()) as recency_in_month,
	case
		when lifespan_in_month > 12 and total_spends > 5000 then 'VIP'
		when lifespan_in_month > 12 and total_spends <= 5000 then 'Regular'
		else 'New'
	end customer_segments,
	total_orders,
	total_spends,
	total_quantity,
	total_products,
	last_order_date,
	lifespan_in_month,
	case 
		when total_orders = 0 then 0
		else total_spends/total_orders
	end as avg_order_value,
	case	
		when lifespan_in_month = 0 then  total_spends
		else total_spends/lifespan_in_month
	end as avg_monthly_spend
from customer_aggregations;

