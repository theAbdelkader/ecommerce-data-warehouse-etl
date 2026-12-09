CREATE VIEW analytics.vw_sales_performance AS
 SELECT f.order_id,
    f.order_item_id,
    f.order_purchase_timestamp,
    d.full_date AS order_date,
    d.year AS order_year,
    d.quarter AS order_quarter,
    d.month AS order_month,
    d.month_name AS order_month_name,
    d.day_name AS order_day_name,
    d.is_weekend,
    c.customer_id,
    c.customer_unique_id,
    c.city AS customer_city,
    c.state AS customer_state,
    p.product_id,
    p.product_category_name,
    s.seller_id,
    s.seller_city,
    s.seller_state,
    f.price AS item_price,
    f.freight_value AS shipping_cost,
    (f.price + f.freight_value) AS total_order_item_value
   FROM ((((dw.fact_order_items f
     LEFT JOIN dw.dim_date d ON ((f.order_date_key = d.date_key)))
     LEFT JOIN dw.dim_customers c ON ((f.customer_key = c.customer_key)))
     LEFT JOIN dw.dim_products p ON ((f.product_key = p.product_key)))
     LEFT JOIN dw.dim_sellers s ON ((f.seller_key = s.seller_key)));
