/*
===============================================================================
Product Report
===============================================================================
Purpose:
    - This report consolidates key product metrics and behaviors.

Highlights:
    1. Gathers essential fields such as product name, category, subcategory, and cost.
    2. Segments products by revenue to identify High-Performers, Mid-Range, or Low-Performers.
    3. Aggregates product-level metrics:
       - total orders
       - total sales
       - total quantity sold
       - total customers (unique)
       - lifespan (in months)
    4. Calculates valuable KPIs:
       - recency (months since last sale)
       - average order revenue (AOR)
       - average monthly revenue
===============================================================================
*/

-- =============================================================================
-- Create Report: gold.report_products
-- =============================================================================

-- this will drop the view if it exist and create it again to get the latest data and structure of the view

IF OBJECT_ID('gold.report_product', 'V') IS NOT NULL 
	DROP VIEW gold.report_product;
GO
--- ** creating a view of the customer report it will store in data warehouse

CREATE VIEW gold.report_product AS

with base_query as
(
    -- ** First query is base query in that we join fact and product table
    -- **  to get those coloums which we use to get insides
    select
        s.order_number,
        s.order_date,
        s.customer_key,
        s.sales_amount,
        s.quantity,
        p.product_key,
        p.product_name,
        p.category,
        p.sub_category,
        p.product_cost
    from gold.fact_sales as s
    left join gold.dim_products as p
    on         s.product_key = p.product_key
    where order_date is not null
),
 --** The second_query is for aggregate the all mesures group by products 
product_aggregations as
(
    select  
        product_key,
        product_name,
        category,
        sub_category,
        product_cost,
        DATEDIFF(month, min(order_date), max(order_date)) as lifespan,
        max(order_date) last_sales_date,
        count(distinct order_number) as total_orders,
        sum(sales_amount)as total_sales,
        sum(quantity) as total_quantity_sold,
        count(distinct customer_key) total_customers,
        round(avg(cast(sales_amount as float)/nullif(quantity,0)),1) as avg_selling_price
    from base_query group by product_key, product_name, category, sub_category, product_cost
)
--** this last query is to get the main key performance indicator of products
select 
    product_key,
    product_name,
    category,
    sub_category,
    product_cost,
    last_sales_date,
    DATEDIFF(month,last_sales_date, getdate()) as recency_in_month,
    case
       when total_sales > 50000 then 'High_Performers'
       when total_sales >=10000 then 'Mid_Range'
       else 'Low_Performers'
    end as  product_segment,
    lifespan,
    total_orders,
    total_sales,
    total_quantity_sold,
    total_customers,
    avg_selling_price,
   -- Average Order Revenue (AOR)
     case 
        when total_orders = 0 then  total_sales
        else total_sales/total_orders
     end as avg_order_revenue,
   -- Average Monthly Revenue (AMO)
     case 
         when lifespan = 0 then total_sales
         else total_sales/lifespan
     end as avg_monthly_revenue
from product_aggregations;


