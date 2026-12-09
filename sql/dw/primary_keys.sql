ALTER TABLE ONLY dw.dim_customers
    ADD CONSTRAINT dim_customers_pkey PRIMARY KEY (customer_key);

ALTER TABLE ONLY dw.dim_date
    ADD CONSTRAINT dim_date_pkey PRIMARY KEY (date_key);

ALTER TABLE ONLY dw.dim_products
    ADD CONSTRAINT dim_products_pkey PRIMARY KEY (product_key);

ALTER TABLE ONLY dw.dim_sellers
    ADD CONSTRAINT dim_sellers_pkey PRIMARY KEY (seller_key);

ALTER TABLE ONLY dw.fact_order_items
    ADD CONSTRAINT fact_order_items_pkey PRIMARY KEY (fact_order_item_key);

ALTER TABLE ONLY dw.fact_payments
    ADD CONSTRAINT fact_payments_pkey PRIMARY KEY (fact_payment_key);

ALTER TABLE ONLY dw.fact_reviews
    ADD CONSTRAINT fact_reviews_pkey PRIMARY KEY (fact_review_key);
