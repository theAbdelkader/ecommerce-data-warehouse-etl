CREATE TABLE dw.fact_reviews (
    fact_review_key integer NOT NULL,
    review_id character varying(100),
    order_id character varying(100),
    customer_key integer,
    review_date_key integer,
    review_score integer,
    sentiment character varying(20),
    review_comment_title text,
    review_comment_message text,
    review_creation_date timestamp without time zone
);
