-- Active: 1790170267664@@127.0.0.1@5432@northwind_dbt
SELECT
    c.country_name,
    COUNT(o.order_id)
FROM {{ref('sdim_country')}} c
JOIN {{ref('dim_customer')}} cu ON cu.country_id = c.country_id
JOIN {{ref('fact_order')}} o ON cu.customer_id = o.customer_id
GROUP BY country_name