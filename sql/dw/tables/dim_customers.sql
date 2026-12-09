CREATE TABLE dw.dim_customers (
    customer_key integer NOT NULL,
    customer_id character varying(100),
    customer_unique_id character varying(100),
    city character varying(100),
    state character varying(20)
);
