CREATE SEQUENCE dw.dim_customers_customer_key_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;

ALTER SEQUENCE dw.dim_customers_customer_key_seq OWNED BY dw.dim_customers.customer_key;

CREATE SEQUENCE dw.dim_products_product_key_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;

ALTER SEQUENCE dw.dim_products_product_key_seq OWNED BY dw.dim_products.product_key;

CREATE SEQUENCE dw.dim_sellers_seller_key_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;

ALTER SEQUENCE dw.dim_sellers_seller_key_seq OWNED BY dw.dim_sellers.seller_key;

CREATE SEQUENCE dw.fact_order_items_fact_order_item_key_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;

ALTER SEQUENCE dw.fact_order_items_fact_order_item_key_seq OWNED BY dw.fact_order_items.fact_order_item_key;

CREATE SEQUENCE dw.fact_payments_fact_payment_key_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;

ALTER SEQUENCE dw.fact_payments_fact_payment_key_seq OWNED BY dw.fact_payments.fact_payment_key;

CREATE SEQUENCE dw.fact_reviews_fact_review_key_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;

ALTER SEQUENCE dw.fact_reviews_fact_review_key_seq OWNED BY dw.fact_reviews.fact_review_key;

ALTER TABLE ONLY dw.dim_customers ALTER COLUMN customer_key SET DEFAULT nextval('dw.dim_customers_customer_key_seq'::regclass);

ALTER TABLE ONLY dw.dim_products ALTER COLUMN product_key SET DEFAULT nextval('dw.dim_products_product_key_seq'::regclass);

ALTER TABLE ONLY dw.dim_sellers ALTER COLUMN seller_key SET DEFAULT nextval('dw.dim_sellers_seller_key_seq'::regclass);

ALTER TABLE ONLY dw.fact_order_items ALTER COLUMN fact_order_item_key SET DEFAULT nextval('dw.fact_order_items_fact_order_item_key_seq'::regclass);

ALTER TABLE ONLY dw.fact_payments ALTER COLUMN fact_payment_key SET DEFAULT nextval('dw.fact_payments_fact_payment_key_seq'::regclass);

ALTER TABLE ONLY dw.fact_reviews ALTER COLUMN fact_review_key SET DEFAULT nextval('dw.fact_reviews_fact_review_key_seq'::regclass);
