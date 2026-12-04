SELECT
    b.year,
    AVG(r.rating) AS average_rating
FROM {{ref('fact_rating')}} r
JOIN {{ref('dim_book')}} b ON r.isbn = b.isbn
GROUP BY year