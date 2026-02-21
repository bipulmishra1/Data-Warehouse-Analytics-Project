/*
===============================================================================
DDL Script: Create Gold Views
===============================================================================
Script Purpose:
    This script creates views for the Gold layer in the data warehouse. 
    The Gold layer represents the final dimension and fact tables (Star Schema)

    Each view performs transformations and combines data from the Silver layer 
    to produce a clean, enriched, and business-ready dataset.

Usage:
    - These views can be queried directly for analytics and reporting.
===============================================================================
*/

-- =============================================================================
-- Create Dimension: gold.dim_customers
-- =============================================================================
IF OBJECT_ID('gold.dim_customers', 'V') IS NOT NULL
    DROP VIEW gold.dim_customers;
GO

create view gold.dim_customers As

	select 
		ROW_NUMBER () over (order by cst_id) as customer_key,
		ci.cst_id as customer_id,
		ci.cst_key as customer_number,
		ci.cst_firstname as first_name,
		ci.cst_lastname as last_name,
		cl.cntry as country,
		ci.cst_marital_status as marital_status,
		case
			when ci.cst_gndr != 'n/a' then ci.cst_gndr -- CRM is the Master Table for Gender Info
			else coalesce(ca.gen,'n/a')
		end as  gender,
		ca.bdate as birthdate,
		ci.cst_create_date as create_date
	from silver.crm_cust_info as ci
	left join silver.erp_cust_az12 as ca
	on		ci.cst_key = ca.cid 
	left join silver.erp_loc_a101 as cl
	on		ci.cst_key= cl.cid;

GO
-- =============================================================================
-- Create Dimension: gold.dim_products
-- =============================================================================
IF OBJECT_ID('gold.dim_products', 'V') IS NOT NULL
    DROP VIEW gold.dim_products;
GO

create view gold.dim_products as
	
	select
		ROW_NUMBER() over (order by pd.prd_start_dt,pd.prd_key) as product_key,
		pd.prd_id as product_id, 
		pd.prd_key as product_number,
		pd.prd_nm as product_name,
		pd.cat_id as category_id,
		pc.cat as category,
		pc.subcat as sub_category,
		pc.maintenance ,
		pd.prd_cost as product_cost,
		pd.prd_line as product_line,
		pd.prd_start_dt as start_date
	from silver.crm_prd_info as pd 
	left join silver.erp_px_cat_g1v2 as pc
	on		pd.cat_id = pc.id 
	where pd.prd_end_dt is null;				-- Filter out all  Historical data 

GO

-- =============================================================================
-- Create Fact Table: gold.fact_sales
-- =============================================================================
IF OBJECT_ID('gold.fact_sales', 'V') IS NOT NULL
    DROP VIEW gold.fact_sales;
GO

create view gold.fact_sales as

	select 
		sd.sls_ord_num as order_number,
		gdc.customer_key,
		gdp.product_key,
		sd.sls_order_dt as order_date,
		sd.sls_ship_dt as shipping_date,
		sd.sls_due_dt as due_date,
		sd.sls_sales as sales_amount,
		sd.sls_quantity as quantity, 
		sd.sls_price as price
	from silver.crm_sales_details as sd 
	left join gold.dim_products as gdp
	on			sd.sls_prd_key = gdp.product_number
	left join gold.dim_customers as gdc
	on			sd.sls_cust_id = gdc.customer_id;

Go




