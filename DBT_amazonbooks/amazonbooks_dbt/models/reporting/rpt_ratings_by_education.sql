SELECT
    u.education,
    AVG(r.rating) AS average_rating
FROM{{ref('fact_rating')}} r
JOIN {{ref('dim_user')}} u ON r.user_id = u.user_id
GROUP BY education