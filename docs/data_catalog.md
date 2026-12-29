
# Data Dictionary — Gold Layer
## Why the Gold Layer?
The **Gold Layer** is the business-ready consumption layer in the Medallion Architecture. After raw ingestion (**Bronze**) and cleansing/standardization (**Silver**), **Gold** models data into a **Star Schema** (Dimensions and Facts) tailored for analytics, BI tools (such as Power BI), and executive reporting.

### Key Benefits
- **Analytics-Ready Modeling:** Separates descriptive entities (`dim_customers`, `dim_product`) from transactional metrics (`fact_sales`) for intuitive querying and aggregations.
- **Business-Friendly Naming & Structure:** Uses clear column names, unified types, and surrogate keys (`customer_key`, `product_key`) to decouple reporting from source-system quirks.
- **Single Source of Truth:** Enforces consistent joins, deduplicated entities, and reconciled sales/pricing rules so every dashboard reports the same numbers.
- **Performance & Maintainability:** Exposes clean `Views` with explicit foreign-key relationships, making semantic layers and documentation (`data_dictionary.md`) easy to govern.

## 1. `gold.dim_customers`
* **Purpose:** Stores customer details enriched with demographic and geographic data from CRM and ERP sources for reporting and analytics.
* **Columns:**

| Column Name | Data Type | Description & Example |
| :--- | :--- | :--- |
| `customer_key` | `INT` | Surrogate key uniquely identifying each customer record in the dimension table (e.g., `1`). |
| `customer_id` | `INT` | Unique numerical identifier assigned to each customer in CRM (e.g., `11000`). |
| `customer_number` | `VARCHAR(50)` | Alphanumeric identifier representing the customer for tracking and referencing (e.g., `'AW00011000'`). |
| `first_name` | `VARCHAR(50)` | The customer's first name after trimming whitespace (e.g., `'Jon'`). |
| `last_name` | `VARCHAR(50)` | The customer's last or family name after trimming whitespace (e.g., `'Yang'`). |
| `country` | `VARCHAR(50)` | Standardized country of residence for the customer (e.g., `'Australia'`, `'Germany'`, `'United States'`, `'n/a'`). |
| `marital_status` | `VARCHAR(50)` | Standardized marital status of the customer (e.g., `'Married'`, `'Single'`, `'n/a'`). |
| `gender` | `VARCHAR(50)` | Standardized gender of the customer (e.g., `'Male'`, `'Female'`, `'n/a'`). |
| `birthdate` | `DATE` | The customer's date of birth, formatted as `YYYY-MM-DD`, with future dates set to `NULL` (e.g., `1971-10-06`). |
| `create_date` | `DATE` | The date when the customer record was created in the source system (e.g., `2025-10-06`). |

---

## 2. `gold.dim_product`
* **Purpose:** Provides information about products, their hierarchy/categories, pricing attributes, and maintenance flags.
* **Columns:**

| Column Name | Data Type | Description & Example |
| :--- | :--- | :--- |
| `product_key` | `INT` | Surrogate key generated via `ROW_NUMBER()` to uniquely identify each active product record (e.g., `1`). |
| `product_id` | `INT` | Unique identifier of the product in CRM (e.g., `210`). |
| `product_number` | `VARCHAR(50)` | Product business code extracted from `prd_key` for referencing and joins (e.g., `'BK-R93R-62'`). |
| `product_name` | `VARCHAR(50)` | Descriptive name of the product (e.g., `'Sport-100 Helmet, Red'`). |
| `product_cost` | `INT` | Base cost of the product with `NULL` values defaulted to `0` (e.g., `12`). |
| `product_line` | `VARCHAR(50)` | Standardized product line classification (e.g., `'Road'`, `'Mountain'`, `'Other Sales'`, `'Touring'`, `'n/a'`). |
| `product_start_date` | `DATE` | Start date when the product version became active (e.g., `2011-07-01`). |
| `category_id` | `VARCHAR(50)` | Normalized category key derived from `prd_key` to link with ERP categories (e.g., `'AC_BC'`). |
| `category` | `VARCHAR(50)` | High-level product category from ERP (e.g., `'Accessories'`). |
| `subcategory` | `VARCHAR(50)` | Detailed product subcategory from ERP (e.g., `'Bottles and Cages'`). |
| `maintenance` | `VARCHAR(50)` | Indicates whether the product requires maintenance (e.g., `'Yes'`, `'No'`, `'n/a'`). |

---

## 3. `gold.fact_sales`
* **Purpose:** Stores transactional sales fact records linked to customer and product dimensions for revenue, volume, and fulfillment analysis.
* **Columns:**

| Column Name | Data Type | Description & Example |
| :--- | :--- | :--- |
| `order_number` | `VARCHAR(50)` | Unique sales order identifier from CRM (e.g., `'SO43703'`). |
| `product_key` | `INT` | Foreign key referencing `gold.dim_product.product_key` (e.g., `14`). |
| `customer_key` | `INT` | Foreign key referencing `gold.dim_customers.customer_key` (e.g., `5662`). |
| `order_date` | `DATE` | Date when the order was placed (e.g., `2010-12-30`). |
| `ship_date` | `DATE` | Date when the order was shipped to the customer (e.g., `2011-01-06`). |
| `due_date` | `DATE` | Contractual due date for the order (e.g., `2011-01-11`). |
| `sales` | `INT` | Reconciled total sales amount for the line item (e.g., `3578`). |
| `quantity` | `INT` | Number of units ordered in the transaction line (e.g., `1`). |
| `price` | `INT` | Reconciled unit price of the product at sale time (e.g., `3578`). |

