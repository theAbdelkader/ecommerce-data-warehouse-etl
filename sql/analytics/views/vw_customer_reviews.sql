CREATE VIEW analytics.vw_customer_reviews AS
 SELECT fr.fact_review_key,
    fr.review_id,
    fr.order_id,
    fr.review_creation_date,
    d.full_date AS review_date,
    d.year AS review_year,
    d.month_name AS review_month_name,
    c.customer_id,
    c.city AS customer_city,
    c.state AS customer_state,
    fr.review_score,
    fr.sentiment,
    fr.review_comment_title,
    fr.review_comment_message
   FROM ((dw.fact_reviews fr
     LEFT JOIN dw.dim_date d ON ((fr.review_date_key = d.date_key)))
     LEFT JOIN dw.dim_customers c ON ((fr.customer_key = c.customer_key)));
