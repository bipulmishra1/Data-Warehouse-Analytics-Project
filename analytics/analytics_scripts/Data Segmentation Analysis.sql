 
		--------=========  Data Segmentation Analysis ==========------------

--- Group the data based on a spacific range.
--- * Help understand the correlation between two measures.
	 
----[Measure] By [Measure]
	--- like
		---- Total Products By Sales Range
		---- Total Customer By Age 

		/*
===============================================================================
Purpose:
    - To group data into meaningful categories for targeted insights.
    - For customer segmentation, product categorization, or regional analysis.

SQL Functions Used:
    - CASE: Defines custom segmentation logic.
    - GROUP BY: Groups data into segments.
===============================================================================
*/


---  Segment products into cost range and 
---	 count how many products fall each segment?


with cost_range as
(
	select 
		product_cost,
		case 
		when product_cost < 100 then 'Below 100'
		when product_cost between 100 and 500 then '100 - 500'
		when product_cost between 500 and 1000 then '500 - 1000'
		else 
			'Above 1000'
		end as range
	from gold.dim_products
)

select 
	range,
	count(product_cost) as count_product
from cost_range group by range 
order by count_product desc;


--Group customers into three segments based on their spending behavior.
-- VIP: at least 12 months of history and spending more than 5000.
-- Regular: at least 12 months of history but spending 5000 or less.
-- New: lifespan less then 12 months.
-- And find the total number of customers by each group.

with order_dates as
(
	select
		customer_key,
		datediff(month, min(order_date), max(order_date)) as history,
		sum(sales_amount) as cust_total_spend
	from gold.fact_sales
	group by customer_key
),
group_of_cust as
(
	select 
		customer_key,
		case
		when history > 12 and cust_total_spend > 5000 then 'VIP'
		when history > 12 and cust_total_spend <= 5000 then 'Regular'
		else 'New'
		end cust_groups
	from order_dates
)

select 
	cust_groups,
	count(customer_key) no_of_cust
from group_of_cust
group by cust_groups
order by no_of_cust desc;



		