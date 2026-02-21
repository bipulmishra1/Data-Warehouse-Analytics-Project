		
		---------====== PERFORMANCE ANALYSIS (Year-over-Year, Month-over-Month)=======----------

--- Finding the different between current[measure] and target[measure] is performence analysis
------ Current[Measure] - Target[Measure]
------Like
---- Current Sales - Average sales
---- current year sales - previous year sales
---- current sales - lowest sales


-------	 | |currect sales| Target sales |                 Performance                   |
-------	 |a|     300     |     400      | 300-400 = -100 (below target worst performer) |
-------	 |b|     600     |     400      | 600-400 = 200	 (above target best performer)	|
-------	 |c|     400     |     400      | 400-400 = 0	 (below target good performer)	|

-- For this type of analysis we use Window Fuctions

-------------------XXXXXXXXXXXXX----------------XXXXXXXXXXXXXXXX------------------

/*
===============================================================================
Purpose:
    - To measure the performance of products, customers, or regions over time.
    - For benchmarking and identifying high-performing entities.
    - To track yearly trends and growth.

SQL Functions Used:
    - LAG(): Accesses data from previous rows.
    - AVG() OVER(): Computes average values within partitions.
    - CASE: Defines conditional logic for trend analysis.
===============================================================================
*/



-- Q) Analyze the yearly performance of products by comparing each 
--	  product's sales to both its average sales performence and the previous year's sales.


with yearly_product_sales as
(
	select 
		year(s.order_date) as order_year,
		p.product_name,
		sum(s.sales_amount) as current_sale
	from gold.fact_sales as s
	left join gold.dim_products as p
	on		s.product_key = p.product_key
	where year(s.order_date) is not null
	group by year(s.order_date), p.product_name
)
select 
	order_year,
	product_name,
	current_sale,
	avg(current_sale) over (partition by product_name) as avg_product_sales,
	current_sale - (avg(current_sale) over (partition by product_name)) as diff_avg,
	case 
		when current_sale - (avg(current_sale) over (partition by product_name)) < 0 then 'below average'
		when current_sale - (avg(current_sale) over (partition by product_name)) > 0 then 'above average'
	else 
		'average'
	end as sales_status,
	---- Year over Year Analysis-----

	lag(current_sale) over (partition by product_name order by order_year) as previous_sales,
	current_sale - lag(current_sale) over (partition by product_name order by order_year) as cur_prv_diff,
	case
		when lag(current_sale) over (partition by product_name order by order_year) < 0 then 'decrease sales'
		when lag(current_sale) over (partition by product_name order by order_year) > 0 then 'increase sales'
	else 
		'no change in sales'
	end as cur_prv_sales_diff_status

from yearly_product_sales 
order by product_name,order_year;


-- same as above only this one is by category


with yearly_sales as
(
	select 
		year(order_date) as order_year,
		p.category,
		sum(sales_amount) current_sales
	from gold.fact_sales as s
	left join gold.dim_products as p
	on		s.product_key = p.product_key
	where year(order_date) is not null 
	group by year(order_date),category
) 
select  
	order_year,
	category,
	current_sales,
	avg(current_sales) over (partition by category) as avg_sales_category,
	current_sales - avg(current_sales) over (partition by category) as diff_avg,
	case 
		when current_sales - avg(current_sales) over (partition by category) < 0 then 'below average'
		when current_sales - avg(current_sales) over (partition by category) > 0 then 'above average'
	else 
		'average'
	end  diff_avg_status,
	lag(current_sales) over(partition by category order by order_year) as  previous_yr_sales,
	current_sales - lag(current_sales) over (partition by category order by order_year) as cur_prv_diff,
	case 
		when current_sales - lag(current_sales) over(partition by category order by order_year) < 0 then 'Decrease'
		when current_sales - lag(current_sales) over(partition by category order by order_year) > 0 then 'Increase'
	else 
		'no change'
	end  diff_avg_status

from yearly_sales
order by category, order_year;




