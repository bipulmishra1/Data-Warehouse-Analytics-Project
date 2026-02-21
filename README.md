# Data Warehouse and Analytics Project

Welcome to the Data Warehouse and Analytics Project repository!
This project demonstrates a comprehensive data warehousing and analytics solution — from building a modern data warehouse to generating actionable insights. Designed as a portfolio project, it highlights industry best practices in data engineering and analytics.
---

## Overview

  This repository contains:
  
  - **Warehouse layer**: SQL Server scripts for schema design, ETL and data integration.
    
  - **Analytics layer**: SQL scripts showcasing analytical techniques such as  trend analysis (changes over time), cumulative calculations, performance measurement, data segmentation, and part‑to‑whole analysis.
    
  - **Sample datasets**: CSV files provided for convenience, enabling you to run scripts without needing the full warehouse setup.
    
  Important Note: 
  
  - **The scripts are designed to run against tables from my sql‑data‑warehouse repository.**
    
  - **If you prefer to use the CSV files in this repository, you can run the scripts directly, though some column names may differ from the original warehouse schema.**
    
  - **If you use the sql‑data‑warehouse repository itself, you don’t need to run init_database.sql,\since the tables already exist there.**

## Repository Structure

    Data-Warehouse-Analytics-Project/
    |
    |── warehouse/
    |   ├── warehouse_datasets/ # Source CSVs for warehouse build
    |   ├── warehouse_docs/ # ERD, schema diagrams, documentation
    |   └── warehouse_scripts/ # SQL scripts for schema, ETL, transformations
    |── analytics/
    |  ├── analytics_datasets/ # Sample CSVs for analysis
    |  ├── analytics_docs/ # Query notes, methodology, explanations
    |  └── analytics_scripts/ # SQL scripts for insights (trends, KPIs, segmentation)
    |
    └── README.md # Project overview

## Project Requirements

  ### Building the Data Warehouse (Data Engineering)

  #### Objective  
  Develop a modern data warehouse using SQL Server to consolidate sales data, enabling analytical reporting and informed decision-making.
  
  #### Specifications
  - **Data Sources**: Import data from two source systems (ERP and CRM) provided as CSV files.
  - **Data Quality**: Cleanse and resolve data quality issues prior to analysis.
  - **Integration**: Combine both sources into a single, user-friendly data model designed for analytical queries.
  - **Scope**: Focus on the latest dataset only; historization of data is not required.
  - **Documentation**: Provide clear documentation of the data model to support both business stakeholders and analytics teams.

---
  ### BI: Analytics & Reporting (Data Analysis)

  #### Objective
  Develop SQL-based analytics to deliver detailed insights into:
  - **Customer Behavior**
  - **Product Performance**
  - **Sales Trends**

## Deliverables

  - **Cleaned and integrated warehouse schema**

  - **SQL scripts for advanced analytics (trends, segmentation, KPIs)**

  - **Sample datasets for practice and reproducibility**

  - **Documentation including schema diagrams and methodology notes**
---

## Conclusion
  This project demonstrates the full lifecycle of data engineering and analytics — from raw data ingestion to actionable insights. It serves as both a learning resource and a portfolio showcase of modern data practices.
