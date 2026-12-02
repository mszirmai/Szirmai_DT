SELECT
    ROW_NUMBER() OVER(ORDER BY country_name) AS country_id,
    country_name
FROM (
    SELECT DISTINCT country AS country_name FROM {{ref('stg_customers')}}
)