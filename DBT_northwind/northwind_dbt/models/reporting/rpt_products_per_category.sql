SELECT
    c.category_name,
    COUNT(p.product_id)
FROM {{ref('dim_product')}} p
JOIN {{ref('sdim_category')}} c ON p.category_id = c.category_id
GROUP BY category_name