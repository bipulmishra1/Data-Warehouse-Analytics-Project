/*
===============================================================================
Date Range Exploration 
===============================================================================
Purpose:
    - To determine the temporal boundaries of key data points.
    - To understand the range of historical data.

SQL Functions Used:
    - MIN(), MAX(), DATEDIFF()
===============================================================================
*/


--- find the date of the first and last order?
---  total duration in months.

select 
min(order_date) as fist_date,
max(order_date) as last_year,
datediff(year , min(order_date),max(order_date)) as order_range_years
from gold.fact_sales;


--- find the youngest and the oldest customer

select  min(birthdate) as oldest_birthdate,
DATEDIFF(year,min(birthdate), GETDATE()) as oldest_age,
max(birthdate) as youngest_birthdate,
DATEDIFF(year,max(birthdate), GETDATE()) as youngest_age
from gold.dim_customers;   
