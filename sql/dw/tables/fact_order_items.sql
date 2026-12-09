CREATE TABLE dw.fact_order_items (
    fact_order_item_key integer NOT NULL,
    order_id character varying(50),
    order_item_id integer,
    customer_key integer,
    product_key integer,
    seller_key integer,
    price numeric(10,2),
    freight_value numeric(10,2),
    order_purchase_timestamp timestamp without time zone,
    order_date_key integer
);
