SELECT 
    ROW_NUMBER() OVER(ORDER BY city_name) AS city_id,
    city_name 
    FROM (
        SELECT DISTINCT city AS city_name
        FROM {{ref('stg_customers')}}
    )