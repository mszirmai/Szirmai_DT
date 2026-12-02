SELECT 
    ROW_NUMBER() OVER(ORDER BY address) AS address_id,
    address 
FROM (SELECT DISTINCT address FROM {{ref('stg_customers')}})