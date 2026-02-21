--** Change Over Time Trends----
	--** Measure by Date Dimenstions
        -- examples
		--** Total sales by Year
		--** Avarage cost by Month

/*
===============================================================================
Change Over Time Analysis
===============================================================================
Purpose:
    - To track trends, growth, and changes in key metrics over time.
    - For time-series analysis and identifying seasonality.
    - To measure growth or decline over specific periods.

SQL Functions Used:
    - Date Functions: DATEPART(), DATETRUNC(), FORMAT()
    - Aggregate Functions: SUM(), COUNT(), AVG()
===============================================================================
*/


-- Analyze Sales Performance Over Time by year?
-- Quick Date Functions

SELECT 
    YEAR(order_date) as order_year,
    sum(sales_amount) as total_sales,
    count(distinct customer_key) as no_of_cust,
    sum(quantity)as sales_quantity
FROM GOLD.fact_sales 
WHERE order_date IS NOT NULL
group by YEAR(order_date) 
order by order_year;

-- Analyze Sales Performance Over Time by month?

--- Finding total sales, total customer, total quantity by month 

-- by datename fuction

SELECT 
    DATENAME(MONTH, order_date) AS order_month, 
    SUM(sales_amount) AS total_sales, 
    COUNT(DISTINCT customer_key) AS total_customer, 
    SUM(quantity) AS total_quantity 
    FROM gold.fact_sales 
WHERE order_date IS NOT NULL 
GROUP BY DATENAME(MONTH, order_date), MONTH(order_date) 
ORDER BY MONTH(order_date);

-- same as above but using datetrunc fuction to retrive monthly
-- by datetrunc  fuction

select 
    count(product_key) as total_product_order,
    DATETRUNC(month,order_date) as dates
from gold.fact_sales group by DATETRUNC(month,order_date)
having DATETRUNC(month,order_date) is not null
order by dates asc;

-- same as above but using datetrunc fuction to retrive yearly from date

select 
    count(product_key) as total_product_order,
    DATETRUNC(year,order_date) as years
from gold.fact_sales group by DATETRUNC(year,order_date)
having DATETRUNC(year,order_date) is not null
order by years asc ;

-- Finding how many customer were born in which month and year? 
-- by using format fuction

select 
    count(product_key) as total_product_order,
    FORMAT(order_date,'yyyy-MMM') as order_date
from gold.fact_sales group by FORMAT(order_date,'yyyy-MMM')
having FORMAT(order_date,'yyyy-MMM') is not null
order by order_date asc ;


-- Finding how many customer were born in which year? 
select 
    FORMAT(birthdate,'yyyy') as years,
    COUNT(customer_key) as total_customer
from gold.dim_customers group by  FORMAT(birthdate,'yyyy')
having  FORMAT(birthdate,'yyyy') is not null;


