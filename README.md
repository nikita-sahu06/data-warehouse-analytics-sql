# Data Warehouse Analytics (SQL Server / T-SQL)

An end-to-end SQL analytics portfolio project built on a three-table Data Warehouse star schema (`gold.dim_customers`, `gold.dim_products`, `gold.fact_sales`). It progresses from database initialization and exploratory data analysis (EDA) to trend tracking, cumulative running totals, year-over-year (YoY) performance comparisons, segmentation, and reporting.

![Analysis Overview](reports/analysis_overview.png)

## Dataset & Schema
Three CSV files (~5 MB total) located in the `datasets/` folder, loaded into the `gold` schema in SQL Server:
- **`gold.dim_customers`** (`dim_customers.csv`) — Customer demographics (`customer_key`, `country`, `marital_status`, `gender`, `birthdate`, `create_date`).
- **`gold.dim_products`** (`dim_products.csv`) — Product hierarchy and pricing (`product_key`, `product_name`, `category`, `subcategory`, `maintenance`, `cost`, `product_line`).
- **`gold.fact_sales`** (`fact_sales.csv`) — Transaction-level sales (`order_number`, `product_key`, `customer_key`, `order_date`, `shipping_date`, `due_date`, `sales_amount`, `quantity`, `price`).
*

## Project Structure & SQL Scripts

| Order | Script | Analysis Type | What It Covers |
| :--- | :--- | :--- | :--- |
| 00 | `00init_database.sql` | **Database Setup** | Drops/recreates `DataWarehouseAnalytics`, creates `gold` schema & tables, and bulk-loads the 3 CSV files. |
| 02 | `02database_exploration.sql` | **Schema Exploration** | Inspects database tables and columns via `INFORMATION_SCHEMA`. |
| 03 | `03dimension_exploration.sql` | **Dimension Exploration** | Lists distinct customer countries and product categories, subcategories, and names. |
| 04 | `04dates_exploration.sql` | **Date Exploration** | Finds first/last order and shipping dates, order range in years, and oldest/youngest customers. |
| 05 | `05measures_exploration.sql` | **Measure Exploration** | Calculates core KPIs (total sales, quantity, avg price, orders, products, customers) in a unified summary report. |
| 06 | `06magnitude_exploration.sql` | **Magnitude Analysis** | Breaks down customers by country/gender, products and avg cost by category, revenue by category/customer, and sold items by country. |
| 07 | `07ranking_analysis.sql` | **Ranking Analysis** | Identifies the top 5 and bottom 5 revenue-generating products using `TOP` and `ROW_NUMBER()`. |
| 08 | `08change_over_time_analysis.sql` | **Change Over Time** | Tracks yearly sales, total customers, and total quantity sold. |
| 09 | `09cumulative_analysis.sql` | **Cumulative Analysis** | Computes yearly total sales and cumulative running total using `DATETRUNC` and window `SUM()`. |
| 10 | `10performance_analysis.sql` | **Performance Analysis** | Uses CTEs, `AVG() OVER`, and `LAG()` to compare each product's yearly sales against its average and prior year (YoY). |
| 11 | `11part_to_whole_analysis.sql` | **Part-to-Whole Analysis** | Evaluates category/segment contribution to total sales. |
| 12 | `12data_segmentation.sql` | **Data Segmentation** | Segments customers and products into analytical tiers. |
| 13 | `13customer_report.sql` | **Customer Report** | Consolidated customer-level reporting script. |
| 14 | `14product_analysis.sql` | **Product Report** | Consolidated product-level reporting script. |

## Tools & SQL Concepts Used
- **Database:** Microsoft SQL Server (T-SQL)
- **Tools:** SQL Server Management Studio (SSMS) & Visual Studio Code
- **Key Techniques:** `BULK INSERT`, `INFORMATION_SCHEMA`, `JOIN`s, `GROUP BY`, `UNION ALL`, `DATEDIFF`, `DATETRUNC`, Common Table Expressions (CTEs), Window Functions (`ROW_NUMBER`, `SUM() OVER`, `AVG() OVER`, `LAG`), and `CASE` statements.

## How to Run This Project
1. Download or clone this repository to your local machine.
2. Open `scripts/00_init_database.sql` in **SSMS**.
3. Update the three `BULK INSERT ... FROM` file paths to point to the `datasets/` folder on your computer.
4. Execute `00_init_database.sql` to build and populate the database.
5. Run scripts `02_` through `14_` in order to explore each analysis.
