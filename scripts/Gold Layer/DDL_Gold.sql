/*
===============================================================================
DDL Script: Create Gold Views
===============================================================================
Script Purpose:
    This script creates views for the Gold layer in the data warehouse.
    The Gold layer represents the final dimension and fact tables (Star Schema).

    Each view performs transformations and combines data from the Silver layer
    to produce a clean, enriched, and business-ready dataset.

Usage:
    - These views can be queried directly for analytics and reporting.
===============================================================================
*/

-- =============================================================================
-- Create Dimension: gold.dim_customers
-- =============================================================================
CREATE OR ALTER VIEW gold.dim_customers
AS
SELECT
    ROW_NUMBER() OVER (ORDER BY ci.cst_id) AS customer_key,
    ci.cst_id                              AS customer_id,
    ci.cst_key                             AS customer_number,
    ci.cst_firstname                       AS first_name,
    ci.cst_lastname                        AS last_name,
    el.cntry                               AS country,
    ci.cst_marital_status                  AS marital_status,
    CASE
        WHEN ci.cst_gndr != 'n/a' THEN ci.cst_gndr
        ELSE COALESCE(ec.gen, 'n/a')
    END                                    AS gender,
    ec.bdate                               AS birth_date,
    ci.cst_create_date                     AS create_date
FROM silver.crm_cust_info AS ci
LEFT JOIN silver.erp_cust_az12 AS ec
    ON ci.cst_key = ec.cid
LEFT JOIN silver.erp_loc_a101 AS el
    ON ci.cst_key = el.cid;
GO

-- =============================================================================
-- Create Dimension: gold.dim_product
-- =============================================================================
CREATE OR ALTER VIEW gold.dim_product
AS
SELECT
    ROW_NUMBER() OVER (ORDER BY cp.prd_start_dt, cp.prd_key) AS product_key,
    cp.prd_id                                                AS product_id,
    cp.prd_key                                               AS product_number,
    cp.prd_nm                                                AS product_name,
    cp.prd_cost                                              AS product_cost,
    cp.prd_line                                              AS product_line,
    cp.prd_start_dt                                          AS product_start_date,
    cp.cat_id                                                AS category_id,
    ep.cat                                                   AS category,
    ep.subcat                                                AS subcategory,
    ep.maintenance                                           AS maintenance
FROM silver.crm_prd_info AS cp
LEFT JOIN silver.erp_px_cat_g1v2 AS ep
    ON cp.cat_id = ep.id
WHERE cp.prd_end_dt IS NULL;
GO

-- =============================================================================
-- Create Fact Table: gold.fact_sales
-- =============================================================================
CREATE OR ALTER VIEW gold.fact_sales
AS
SELECT
    cs.sls_ord_num  AS order_number,
    gp.product_key  AS product_key,
    dc.customer_key AS customer_key,
    cs.sls_order_dt AS order_date,
    cs.sls_ship_dt  AS ship_date,
    cs.sls_due_dt   AS due_date,
    cs.sls_sales    AS sales_amount,
    cs.sls_quantity AS quantity,
    cs.sls_price    AS price
FROM silver.crm_sales_details AS cs
LEFT JOIN gold.dim_product AS gp
    ON gp.product_number = cs.sls_prd_key
LEFT JOIN gold.dim_customers AS dc
    ON dc.customer_id = cs.sls_cust_id;
GO
