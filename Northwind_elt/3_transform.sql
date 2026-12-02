-- Active: 1790170267664@@127.0.0.1@5432@northwind_elt
\set ON_ERROR_STOP on

CREATE SCHEMA IF NOT EXISTS gold;

-- DATE

CREATE TABLE IF NOT EXISTS gold.sdim_month(
    month_id INT PRIMARY KEY,
    month INT NOT NULL,
    month_name VARCHAR(15) NOT NULL
);

CREATE TABLE IF NOT EXISTS gold.sdim_quarter(
    quarter_id INT PRIMARY KEY,
    quarter INT NOT NULL,
    quarter_label VARCHAR(2) NOT NULL
);

CREATE TABLE IF NOT EXISTS gold.dim_date(
    date_id INT PRIMARY KEY,
--    day_id INT NOT NULL REFERENCES gold.sdim_day (day_id),
    day INT NOT NULL,
    day_of_week INT NOT NULL,
    day_name VARCHAR(10) NOT NULL,
    week INT NOT NULL,
    month_id INT NOT NULL REFERENCES gold.sdim_month (month_id),
    year INT NOT NULL,
    quarter_id INT NOT NULL REFERENCES gold.sdim_quarter (quarter_id)
);

-- CREATE TABLE IF NOT EXISTS gold.sdim_day(
--     day_id INT PRIMARY KEY,
--     day INT NOT NULL,
--     day_of_week VARCHAR(15) NOT NULL
-- );


--CUSTOMER

CREATE TABLE IF NOT EXISTS gold.sdim_address(
    address_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    address VARCHAR(50) NOT NULL UNIQUE
);

CREATE TABLE IF NOT EXISTS gold.sdim_city(
    city_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    city_name VARCHAR(25) NOT NULL UNIQUE
);

CREATE TABLE IF NOT EXISTS gold.sdim_country(
    country_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    country_name VARCHAR(15) NOT NULL UNIQUE
);

CREATE TABLE IF NOT EXISTS gold.dim_customer(
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(50) NOT NULL,
    address_id INT NOT NULL REFERENCES gold.sdim_address (address_id),
    city_id INT NOT NULL REFERENCES gold.sdim_city (city_id),
    country_id INT NOT NULL REFERENCES gold.sdim_country (country_id)
);




--PRODUCT

CREATE TABLE IF NOT EXISTS gold.sdim_category(
    category_id INT PRIMARY KEY,
    category_name VARCHAR(25) NOT NULL
);

CREATE TABLE IF NOT EXISTS gold.sdim_supplier(
    supplier_id INT PRIMARY KEY,
    supplier_name VARCHAR(50) NOT NULL
);

CREATE TABLE IF NOT EXISTS gold.sdim_supplier_address(
    supplier_id INT PRIMARY KEY,
    address VARCHAR(50)
);

CREATE TABLE IF NOT EXISTS gold.sdim_supplier_city(
    supplier_id INT PRIMARY KEY,
    city_name VARCHAR(25) NOT NULL
);

CREATE TABLE IF NOT EXISTS gold.sdim_supplier_country(
    supplier_id INT PRIMARY KEY,
    country_name VARCHAR(15) NOT NULL
);

CREATE TABLE IF NOT EXISTS gold.dim_product(
    product_id INT PRIMARY KEY,
    product_name VARCHAR(50) NOT NULL,
    product_unit VARCHAR(25) NOT NULL,
    category_id INT NOT NULL REFERENCES gold.sdim_category (category_id),
    supplier_id INT NOT NULL REFERENCES gold.sdim_supplier (supplier_id),
    supplier_address_id INT NOT NULL REFERENCES gold.sdim_supplier_address (supplier_id),
    supplier_city_id INT NOT NULL REFERENCES gold.sdim_supplier_city (supplier_id),
    supplier_country_id INT NOT NULL REFERENCES gold.sdim_supplier_country (supplier_id)
);



--SHIPPER

CREATE TABLE IF NOT EXISTS gold.dim_shipper(
    shipper_id INT PRIMARY KEY,
    shipper_name VARCHAR(25) NOT NULL
);

CREATE TABLE IF NOT EXISTS gold.dim_employee(
    employee_id INT PRIMARY KEY,
    first_name VARCHAR(15) NOT NULL,
    last_name VARCHAR(15) NOT NULL
);

DROP TABLE gold.fact_order;
CREATE TABLE IF NOT EXISTS gold.fact_order(
    order_detail_id INT PRIMARY KEY,
    order_id INT,
    product_price DECIMAL(10,2) NOT NULL,
    date_id INT NOT NULL REFERENCES gold.dim_date (date_id),
    customer_id INT NOT NULL REFERENCES gold.dim_customer (customer_id),
    employee_id INT NOT NULL REFERENCES gold.dim_employee (employee_id),
    product_id INT NOT NULL REFERENCES gold.dim_product (product_id),
    shipper_id INT NOT NULL REFERENCES gold.dim_shipper (shipper_id)
);

--think about indexes later
CREATE INDEX ON gold.fact_order(date_id);
CREATE INDEX ON gold.fact_order(customer_id);
CREATE INDEX ON gold.fact_order(employee_id);
CREATE INDEX ON gold.fact_order(product_id);
CREATE INDEX ON gold.fact_order(shipper_id);

---------------------------INSERTING-----------------------------

BEGIN;

TRUNCATE
    gold.fact_order,
    gold.dim_date,
--    gold.sdim_day,
    gold.sdim_month,
    gold.sdim_quarter,
    gold.dim_customer,
    gold.sdim_address,
    gold.sdim_city,
    gold.sdim_country,
    gold.dim_product,
    gold.sdim_category,
    gold.sdim_supplier,
    gold.sdim_supplier_address,
    gold.sdim_supplier_city,
    gold.sdim_supplier_country,
    gold.dim_shipper,
    gold.dim_employee;

INSERT INTO gold.sdim_month(
    month_id,
    month,
    month_name
)
VALUES
    (1,1,'January'),
    (2,2,'February'),
    (3,3,'March'),
    (4,4,'April'),
    (5,5,'May'),
    (6,6,'June'),
    (7,7,'July'),
    (8,8,'August'),
    (9,9,'September'),
    (10,10,'October'),  
    (11,11,'November'),
    (12,12,'December');

INSERT INTO gold.sdim_quarter(
    quarter_id,
    quarter,
    quarter_label
)
VALUES
    (1,1,'Q1'),
    (2,2,'Q2'),
    (3,3,'Q3'),
    (4,4,'Q4');

INSERT INTO gold.dim_date(
    date_id,
    day,
    day_of_week,
    day_name,
    week,
    month_id,
    year,
    quarter_id
)
SELECT
    TO_CHAR(d, 'YYYYMMDD')::INT AS date_id,
    EXTRACT(day FROM d)::INT AS day,
    EXTRACT(isodow FROM d)::INT AS day_of_week,
    TRIM(TO_CHAR(d, 'Day')) AS day_name,
    EXTRACT(week FROM d)::INT AS week,
    EXTRACT(month FROM d)::INT AS month_id,
    EXTRACT(year FROM d)::INT AS year,
    EXTRACT(quarter FROM d)::INT AS quarter
FROM GENERATE_SERIES(
    (SELECT MIN(order_date)::DATE FROM silver.stg_orders),
    (SELECT MAX(order_date)::DATE FROM silver.stg_orders),
    INTERVAL '1 day'
) AS gs(d);

--CUSTOMER

INSERT INTO gold.sdim_address(
    address
)
SELECT DISTINCT address AS address FROM silver.stg_customers;

INSERT INTO gold.sdim_city(
    city_name
)
SELECT DISTINCT city AS city_name FROM silver.stg_customers;

INSERT INTO gold.sdim_country(
    country_name
)
SELECT DISTINCT country AS country_name FROM silver.stg_customers;

INSERT INTO gold.dim_customer(
    customer_id,
    customer_name,
    address_id,
    city_id,
    country_id
)
SELECT cu.customer_id, cu.customer_name,
    a.address_id,
    ci.city_id,
    co.country_id
FROM silver.stg_customers cu
JOIN gold.sdim_address a ON cu.address = a.address
JOIN gold.sdim_city ci ON cu.city = ci.city_name
JOIN gold.sdim_country co ON cu.country = co.country_name;

--PRODUCT

INSERT INTO gold.sdim_category(
    category_id,
    category_name
)
SELECT category_id, category_name
FROM silver.stg_categories;

INSERT INTO gold.sdim_supplier(
    supplier_id,
    supplier_name
)
SELECT supplier_id, supplier_name
FROM silver.stg_suppliers;

INSERT INTO gold.sdim_supplier_address(
    supplier_id,
    address
)
SELECT supplier_id, address
FROM silver.stg_suppliers;

INSERT INTO gold.sdim_supplier_city(
    supplier_id,
    city_name
)
SELECT supplier_id, city
FROM silver.stg_suppliers;

INSERT INTO gold.sdim_supplier_country(
    supplier_id,
    country_name
)
SELECT supplier_id, country
FROM silver.stg_suppliers;

INSERT INTO gold.dim_product(
    product_id,
    product_name,
    product_unit,
    category_id,
    supplier_id,
    supplier_address_id,
    supplier_city_id,
    supplier_country_id
)
SELECT
    p.product_id,
    p.product_name,
    p.unit AS product_unit,
    p.category_id,
    p.supplier_id,
    ssa.supplier_id,
    ssc.supplier_id,
    ssco.supplier_id

FROM silver.stg_products p
JOIN gold.sdim_supplier_address ssa ON p.supplier_id = ssa.supplier_id
JOIN gold.sdim_supplier_city ssc ON p.supplier_id = ssc.supplier_id
JOIN gold.sdim_supplier_country ssco ON p.supplier_id = ssco.supplier_id;


INSERT INTO gold.dim_shipper(
    shipper_id,
    shipper_name
)
SELECT shipper_id, shipper_name
FROM silver.stg_shippers;

INSERT INTO gold.dim_employee(
    employee_id,
    first_name,
    last_name
)
SELECT employee_id, first_name, last_name
FROM silver.stg_employees;

INSERT INTO gold.fact_order(
    order_detail_id,
    order_id,
    product_price,
    date_id,
    customer_id,
    employee_id,
    product_id,
    shipper_id
)
SELECT od.orderdetail_id AS order_detail_id, o.order_id, p.price AS product_price, TO_CHAR(o.order_date, 'YYYYMMDD')::INT AS date_id,
o.customer_id, o.employee_id, p.product_id, o.shipper_id
FROM silver.stg_orders o
INNER JOIN silver.stg_orderdetails od ON o.order_id = od.order_id
INNER JOIN silver.stg_products p ON od.product_id = p.product_id;

COMMIT;