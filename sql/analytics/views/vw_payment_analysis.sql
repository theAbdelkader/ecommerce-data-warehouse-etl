CREATE VIEW analytics.vw_payment_analysis AS
 SELECT fp.fact_payment_key,
    fp.order_id,
    fp.payment_sequential,
    d.full_date AS payment_date,
    d.year AS payment_year,
    d.month_name AS payment_month_name,
    c.customer_id,
    c.city AS customer_city,
    c.state AS customer_state,
    fp.payment_type,
    fp.payment_installments,
    fp.payment_value
   FROM ((dw.fact_payments fp
     LEFT JOIN dw.dim_date d ON ((fp.order_date_key = d.date_key)))
     LEFT JOIN dw.dim_customers c ON ((fp.customer_key = c.customer_key)));
