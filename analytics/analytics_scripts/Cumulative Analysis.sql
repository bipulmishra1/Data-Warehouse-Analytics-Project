						------===== Cumulative Analysis =====----------
				
	--*agg[Cumulative measure] by [Date Dimentions]
		---** Running Total Sales By Year
		---** Moving Avg of Sales By month
		---**  year | Sales|  Running Total  |
			---  2024 | 300  |        300      |
			---  2025 | 100  | 300 + 100 = 400 |
			---  2027 | 350  | 800 + 350 = 1150|

/*
===============================================================================
Purpose:
    - To calculate running totals or moving averages for key metrics.
    - To track performance over time cumulatively.
    - Useful for growth analysis or identifying long-term trends.

SQL Functions Used:
    - Window Functions: SUM() OVER(), AVG() OVER()
===============================================================================
*/

-- Calculate the total sales per month 
-- and the Running total of sales over time 
select 
	order_year,
	order_month,
	total_sales,
	sum(total_sales) over (partition by order_year order by  order_year ,month_by_order) as running_total
from (
		select 
			year(order_date) as order_year,
			month(order_date) as month_by_order,
			datename(month, order_date) as order_month,
			sum(sales_amount) as total_sales 
		from gold.fact_sales 
		where  year(order_date) is not null and datename(month, order_date) is not null
		group by year(order_date),datename(month, order_date),month(order_date)
	 ) as t 
order by order_year asc ,month_by_order asc; 

-- Calculate the avg price per month 
-- and the moving avg price over time 
select 
	order_year,
	order_month,
	avg_sales,
	avg(avg_sales) over( order by order_year, month_for_ordering)
from (
	select 
		year(order_date) as order_year,
		month(order_date) as month_for_ordering,
		datename(month, order_date) as order_month,
		avg(sales_amount) as avg_sales
	from gold.fact_sales
	where year(order_date) is not null
	group by year(order_date),month(order_date),datename(month, order_date)
	) as t
order by order_year,month_for_ordering asc
;
