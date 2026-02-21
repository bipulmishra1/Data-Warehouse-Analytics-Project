
			----------======= Part-to-Whole Analysis (proportional Analysis) =======------------

-- Analyze how an individual part is performing compared to the overall.
---		Allowing us to understand which category has the greatest impact on the business.

	--------Example------
		---- ([Measure]/ Total[Measure])*100 by spacific [dimension]
			--- (sales/total sales)* 100 by category
			--- (quantity/ total quantity)* 100 by country

			--	 | Sales|	  Percentage	|
			--	a| 200	|(200/600)*100 = 33%|
			--	b| 300	|(300/600)*100 = 50%|  **[  Now we can show this Percentage in pie chart ]**
			--	a| 100	|(100/600)*100 = 17%|

			/*
===============================================================================
Purpose:
    - To compare performance or metrics across dimensions or time periods.
    - To evaluate differences between categories.
    - Useful for A/B testing or regional comparisons.

SQL Functions Used:
    - SUM(), AVG(): Aggregates values for comparison.
    - Window Functions: SUM() OVER() for total calculations.
===============================================================================
*/
 

-- Q ) Which categories contribute the most to overall sales?

with category_sales as
(
	select 
		p.category,
		sum(sales_amount) as total_sales
	from gold.fact_sales as s
	left join gold.dim_products as p 
	on		s.product_key = p.product_key
	group by p.category 
)

select 
	category,
	total_sales,
	sum(total_sales)over() as overall_sales,
	concat(ROUND((cast(total_sales as float)*100/sum(total_sales) over()),2), '%')
	as overall_sales_percentage
from category_sales
order by total_sales desc;


-- Q ) Which categories are  mostly  purchased by customer ?

with total_no_of_cust as
(
	select 
		p.category,
		count(c.customer_key) as no_of_cust
	from gold.fact_sales as s
	left join gold.dim_products as p
	on		s.product_key = p.product_key
	left join gold.dim_customers as c
	on		s.customer_key = c.customer_key
	group by p.category)
select 
	category,
	no_of_cust,
	sum(no_of_cust) over() as total_cust,
	(concat(round(cast(no_of_cust *100 as float)/sum(no_of_cust)over(),2),'%'))  as percent_of_cust
from total_no_of_cust
order by no_of_cust desc;



