SELECT
    d.day_name,
    COUNT(r.rating_id)
FROM {{ref('fact_rating')}} r
JOIN {{ref('dim_date')}} d ON r.date_id = d.date_id
GROUP BY d.day_name, d.day_of_week
ORDER BY d.day_of_week