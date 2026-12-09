CREATE TABLE staging.raw_order_reviews (
    review_id character varying(100),
    order_id character varying(100),
    review_score character varying(20),
    review_comment_title text,
    review_comment_message text,
    review_creation_date character varying(100)
);
