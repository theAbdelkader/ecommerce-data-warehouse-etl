# End-to-End E-Commerce Data Warehouse & ETL Pipeline

An end-to-end Data Engineering and Business Intelligence solution built with **PostgreSQL**, **Apache Hop**, and **Power BI**. The project ingests raw e-commerce CSV datasets into a staging layer, transforms and loads them into a dimensional **Star Schema** data warehouse, exposes analytical views, and visualizes business KPIs in an interactive dark-themed Power BI dashboard.

---

## 🏗️ Architecture & Data Flow

1. **Data Sources (`data/raw/`):** 7 raw CSV datasets (`orders`, `customers`, `order_items`, `products`, `sellers`, `payments`, `reviews`).
2. **Staging Layer (`stg` schema):** Raw ingestion pipelines (`01`–`07`) in Apache Hop load source CSV files into PostgreSQL staging tables.
3. **Data Warehouse Layer (`dw` schema):**
   - **Dimensions (`10`–`13`):** Cleansed text fields, standardized null handling, and generated date attributes (`dim_customers`, `dim_products`, `dim_sellers`, `dim_date`).
   - **Facts (`20`–`22`):** Surrogate key lookups and relational modeling (`fact_order_items`, `fact_payments`, `fact_reviews`).
4. **Orchestration (`main_etl_workflow.hwf`):** Automated master workflow managing sequential staging ingestion, pre-load SQL cleanup, dimension builds, and fact loading.
5. **Analytics & BI (`analytics` schema & Power BI):** SQL analytical views feeding a 3-page interactive Power BI report.

---

## 📂 Project Structure

```text
ecommerce-data-warehouse-etl/
├── data/
│   └── raw/                        # Raw CSV source files (orders, customers, items, etc.)
├── diagrams/                       # Architecture diagrams, ERD, and dashboard screenshots
│   ├── dashboard_sales.png
│   ├── dashboard_payments.png
│   └── dashboard_reviews.png
├── pipeline/                       # Apache Hop ETL pipelines (.hpl) & master workflow (.hwf)
│   ├── 01_ingest_orders.hpl
│   ├── 02_ingest_customers.hpl
│   ├── 03_ingest_order_items.hpl
│   ├── 04_ingest_products.hpl
│   ├── 05_ingest_sellers.hpl
│   ├── 06_ingest_payments.hpl
│   ├── 07_ingest_reviews.hpl
│   ├── 10_build_dim_customers.hpl
│   ├── 11_build_dim_products.hpl
│   ├── 12_build_dim_sellers.hpl
│   ├── 13_build_dim_date.hpl
│   ├── 20_build_fact_order_items.hpl
│   ├── 21_build_fact_payments.hpl
│   ├── 22_build_fact_reviews.hpl
│   └── main_etl_workflow.hwf
├── powerbi/
│   └── ecommerce_analytics_dashboard.pbix
├── sql/                            # DDL scripts for stg, dw, and analytics views
├── project-config.json             # Apache Hop project configuration
├── .gitignore
└── README.md

🛠️ Tech Stack
ETL & Orchestration: Apache Hop 2.19.0

Data Warehouse & SQL: PostgreSQL (stg, dw, analytics schemas)

Business Intelligence: Microsoft Power BI Desktop

Version Control: Git & GitHub

📊 Power BI Analytics Dashboard
An interactive 3-page dark-themed Power BI report connected directly to the PostgreSQL analytics views:

Sales Overview: Tracks total revenue, order volume, Average Order Value (AOV), shipping costs, monthly trends, top product categories, and geographic distribution.

Payments Analysis: Analyzes total payment volume, average installment counts, and payment method breakdowns (credit_card, boleto, debit_card, voucher).

Customer Reviews: Monitors average review scores, positive sentiment ratios, star rating distributions, and customer feedback.

Dashboard Previews
1. Sales & Revenue Overview
2. Payments & Installments Analysis
3. Customer Experience & Reviews
🚀 How to Run
Database Setup: Execute the SQL scripts inside sql/ in PostgreSQL to create the stg, dw, and analytics schemas, tables, and views.

Apache Hop Configuration: Open the project folder in Apache Hop (project-config.json configures relative paths automatically) and verify the PostgreSQL database connection metadata.

Execute Master ETL Workflow: Open pipeline/main_etl_workflow.hwf and click Run to execute the full ingestion, cleaning, surrogate key lookup, and warehouse load.

Explore Dashboard: Open powerbi/ecommerce_analytics_dashboard.pbix in Power BI Desktop and click Refresh to load the updated warehouse metrics.


