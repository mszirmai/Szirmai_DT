SELECT
    p.product_id,
    p.product_name,
    p.unit AS product_unit,
    p.category_id,
    p.supplier_id
FROM {{ref('stg_products')}} p
JOIN {{ref('sdim_supplier_address')}} ssa ON p.supplier_id = ssa.supplier_id
JOIN {{ref('sdim_supplier_city')}} ssc ON p.supplier_id = ssc.supplier_id
JOIN {{ref('sdim_supplier_country')}} ssco ON p.supplier_id = ssco.supplier_id