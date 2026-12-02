SELECT
    TO_CHAR(d, 'YYYYMMDD')::INT AS date_id,
    EXTRACT(day FROM d)::INT AS day,
    EXTRACT(isodow FROM d)::INT AS day_of_week,
    TRIM(TO_CHAR(d, 'Day')) AS day_name,
    EXTRACT(week FROM d)::INT AS week,
    EXTRACT(month FROM d)::INT AS month_id,
    EXTRACT(year FROM d)::INT AS year,
    EXTRACT(quarter FROM d)::INT AS quarter
FROM GENERATE_SERIES(
    (SELECT MIN(order_date)::DATE FROM {{ref('stg_orders')}}),
    (SELECT MAX(order_date)::DATE FROM {{ref('stg_orders')}}),
    INTERVAL '1 day'
) AS gs(d)