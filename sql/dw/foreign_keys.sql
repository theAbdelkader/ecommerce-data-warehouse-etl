ALTER TABLE ONLY dw.fact_order_items
    ADD CONSTRAINT fact_order_items_customer_key_fkey FOREIGN KEY (customer_key) REFERENCES dw.dim_customers(customer_key);

ALTER TABLE ONLY dw.fact_order_items
    ADD CONSTRAINT fact_order_items_order_date_key_fkey FOREIGN KEY (order_date_key) REFERENCES dw.dim_date(date_key);

ALTER TABLE ONLY dw.fact_order_items
    ADD CONSTRAINT fact_order_items_product_key_fkey FOREIGN KEY (product_key) REFERENCES dw.dim_products(product_key);

ALTER TABLE ONLY dw.fact_order_items
    ADD CONSTRAINT fact_order_items_seller_key_fkey FOREIGN KEY (seller_key) REFERENCES dw.dim_sellers(seller_key);

ALTER TABLE ONLY dw.fact_payments
    ADD CONSTRAINT fact_payments_customer_key_fkey FOREIGN KEY (customer_key) REFERENCES dw.dim_customers(customer_key);

ALTER TABLE ONLY dw.fact_payments
    ADD CONSTRAINT fact_payments_order_date_key_fkey FOREIGN KEY (order_date_key) REFERENCES dw.dim_date(date_key);

ALTER TABLE ONLY dw.fact_reviews
    ADD CONSTRAINT fact_reviews_customer_key_fkey FOREIGN KEY (customer_key) REFERENCES dw.dim_customers(customer_key);

ALTER TABLE ONLY dw.fact_reviews
    ADD CONSTRAINT fact_reviews_review_date_key_fkey FOREIGN KEY (review_date_key) REFERENCES dw.dim_date(date_key);
