-- Week 2 SQL Sales Analysis Project
-- MySQL setup for the supplied 200-row sales dataset.
-- Create/select the database first:
CREATE DATABASE IF NOT EXISTS week2_sales_project;
USE week2_sales_project;

DROP TABLE IF EXISTS sales;

CREATE TABLE sales (
    order_id INT,
    customer_name VARCHAR(150),
    order_date DATE,
    category VARCHAR(50),
    sub_category VARCHAR(50),
    product_name VARCHAR(150),
    quantity INT,
    unit_price DECIMAL(12,2),
    total_price DECIMAL(12,2),
    region VARCHAR(50)
);

-- Import the supplied SQL_Sales_Dataset_200_Rows.xlsx data into this table
-- using MySQL Workbench: right-click week2_sales_project > Table Data Import Wizard.
-- Map the 10 spreadsheet columns to the matching columns above.
-- Then run 02_sales_analysis_queries.sql.
