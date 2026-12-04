SELECT
    TO_CHAR(d, 'YYYYMMDD')::INT AS date_id,
    d AS full_date,
    EXTRACT(day FROM d)::INT AS day,
    EXTRACT(isodow FROM d)::INT AS day_of_week,
    TRIM(TO_CHAR(d, 'Day')) AS day_name,
    EXTRACT(week FROM d)::INT AS week,
    EXTRACT(month FROM d)::INT AS month,
    TRIM(TO_CHAR(d, 'Month')) AS month_name,
    EXTRACT(quarter FROM d)::INT AS quarter,
    EXTRACT(year FROM d)::INT AS year,
    EXTRACT(isodow FROM d) IN (6,7) AS is_weekend
FROM GENERATE_SERIES(
    (SELECT MIN(rated_at)::DATE FROM {{ref('stg_ratings')}}),
    (SELECT MAX(rated_at)::DATE FROM {{ref('stg_ratings')}}),
    INTERVAL '1 day'
) AS gs(d)