-- Run with: psql -d <your_db> -f 00_run_all.sql   (from inside this folder)
\i 01_schemas.sql
\i staging/tables/raw_customers.sql
\i staging/tables/raw_orders.sql
\i staging/tables/raw_order_items.sql
\i staging/tables/raw_order_payments.sql
\i staging/tables/raw_order_reviews.sql
\i staging/tables/raw_products.sql
\i staging/tables/raw_sellers.sql
\i dw/tables/dim_customers.sql
\i dw/tables/dim_date.sql
\i dw/tables/dim_products.sql
\i dw/tables/dim_sellers.sql
\i dw/tables/fact_order_items.sql
\i dw/tables/fact_payments.sql
\i dw/tables/fact_reviews.sql
\i dw/sequences.sql
\i dw/primary_keys.sql
\i dw/foreign_keys.sql
\i analytics/views/vw_sales_performance.sql
\i analytics/views/vw_payment_analysis.sql
\i analytics/views/vw_customer_reviews.sql

-- Verified
