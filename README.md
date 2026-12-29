# SQL Server Data Warehouse — Medallion Architecture (Bronze, Silver & Gold)

An end-to-end **SQL Server Data Warehouse** implementation following the **Medallion Architecture** (`Bronze` → `Silver` → `Gold`), integrating raw **CRM** and **ERP** CSV sources into clean operational tables and an analytics-ready **Star Schema** (`fact_sales`, `dim_customers`, `dim_products`).

---

## Architecture Overview

![Data Warehouse Architecture](docs/Arch.png)

* **Sources:** CRM and ERP CSV files ingested from structured source folders (`Batch Processing`, `Full Load`, `Truncate & Insert`)
* **Bronze Layer (`Tables`):** Raw ingestion as-is with no transformations
* **Silver Layer (`Tables`):** Cleansed, standardized, normalized, derived, and enriched data loaded via batch `Truncate & Insert`
* **Gold Layer (`Views`):** Business-ready Star Schema views with no separate load step—handling joins, aggregations, and business logic on read
* **Consumption:** BI & Reporting (e.g., Power BI), Ad-Hoc SQL Queries, and Machine Learning workflows

---

## Data Flow (Lineage)

![Data Flow Lineage](docs/Data%20Flow.png)

| Source / Layer | CRM Tables | ERP Tables | Gold Views |
| :--- | :--- | :--- | :--- |
| **Bronze** | `crm_sales_details`, `crm_cust_info`, `crm_prd_info` | `erp_cust_az12`, `erp_loc_a101`, `erp_px_cat_g1v2` | — |
| **Silver** | `crm_sales_details`, `crm_cust_info`, `crm_prd_info` | `erp_cust_az12`, `erp_loc_a101`, `erp_px_cat_g1v2` | — |
| **Gold** | — | — | `fact_sales`, `dim_customers`, `dim_products` |

---

## Data Modeling Transformation

![Data Model Transformation](docs/Data%20Model.png)

### 1. Legacy Model (Bronze / Silver)
Fragmented CRM and ERP tables relying on natural/business keys (`cst_key`, `prd_key`, `cid`, `id`):
* **CRM:** `crm_cust_info`, `crm_prd_info`, `crm_sales_details`
* **ERP:** `erp_cust_az12` (`bdate`, `gen`), `erp_loc_a101` (`cntry`), `erp_px_cat_g1v2` (`cat`, `subcat`, `maintenance`)

### 2. Gold Star Schema
Consolidated analytical views using surrogate keys and clear business naming:
* **`Dim_Product` (`product_key [PK]`):** Combines product attributes from `crm_prd_info` with category hierarchy from `erp_px_cat_g1v2` (`category_id`, `category`, `subcategory`, `maintenance`)
* **`Dim_Customer` (`customer_key [PK]`):** Consolidates customer identity, demographic, and location attributes across CRM and ERP sources
* **`Fact_Sales` (`order_number [ID]`, `product_key [FK]`, `customer_key [FK]`):** Stores transactional dates (`order_date`, `ship_date`, `due_date`) and measures (`sales_amount`, `quantity`, `price`)

---

## Author & Connect
* **LinkedIn:** [Omar Enan](https://www.linkedin.com/in/omarenan455)
[![LinkedIn](https://img.shields.io/badge/LinkedIn-Connect-0A66C2?style=flat&logo=linkedin&logoColor=white)](https://www.linkedin.com/in/omarenan455)

## Repository Structure

```text
├── docs/
│   ├── Arch.png
│   ├── Data Flow.png
│   └── Data Model.png
├── scripts/
│   ├── bronze/
│   ├── silver/
│   └── gold/
└── README.md
