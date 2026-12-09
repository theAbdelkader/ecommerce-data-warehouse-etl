CREATE TABLE dw.dim_date (
    date_key integer NOT NULL,
    full_date date,
    year integer,
    quarter integer,
    month integer,
    month_name character varying(20),
    day integer,
    day_of_week integer,
    day_name character varying(20),
    is_weekend boolean
);
