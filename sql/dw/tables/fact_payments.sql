CREATE TABLE dw.fact_payments (
    fact_payment_key integer NOT NULL,
    order_id character varying(100),
    payment_sequential integer,
    customer_key integer,
    order_date_key integer,
    payment_type character varying(50),
    payment_installments integer,
    payment_value numeric(10,2)
);
