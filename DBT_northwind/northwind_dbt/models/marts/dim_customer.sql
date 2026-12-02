SELECT cu.customer_id, cu.customer_name,
    a.address_id,
    ci.city_id,
    co.country_id
FROM {{ref('stg_customers')}} cu
JOIN {{ref('sdim_address')}} a ON cu.address = a.address
JOIN {{ref('sdim_city')}} ci ON cu.city = ci.city_name
JOIN {{ref('sdim_country')}} co ON cu.country = co.country_name
