{{ config(
    indexes=[
        {'columns': ['order_id']},
        {'columns': ['date_id']},
        {'columns': ['customer_id']},
        {'columns': ['employee_id']},
        {'columns': ['product_id']},
        {'columns': ['shipper_id']}
    ]
) }}

SELECT 
    od.orderdetail_id AS order_detail_id,
    o.order_id,
    p.price AS product_price,
    TO_CHAR(o.order_date, 'YYYYMMDD')::INT AS date_id,
    o.customer_id, 
    o.employee_id, 
    p.product_id,
    o.shipper_id
FROM {{ref('stg_orders')}} o
INNER JOIN {{ref('stg_orderdetails')}} od ON o.order_id = od.order_id
INNER JOIN {{ref('stg_products')}} p ON od.product_id = p.product_id