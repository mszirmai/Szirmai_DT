CREATE SCHEMA IF NOT EXISTS silver;

--categoryid;categoryname;description
CREATE OR REPLACE VIEW silver.stg_categories AS
SELECT
    TRIM(categoryid)::INT AS category_id,
    TRIM(categoryname) AS category_name,
    TRIM(description) AS description
FROM bronze.categories;

--customerid;customername;contactname;address;city;postalcode;country
CREATE OR REPLACE VIEW silver.stg_customers AS
SELECT
    TRIM(customerid)::INT AS customer_id,
    TRIM(customername) AS customer_name,
    TRIM(contactname) AS contact_name,
    TRIM(address) AS address,
    TRIM(city) AS city,
    TRIM(postalcode) AS postal_code,
    TRIM(country) AS country
FROM bronze.customers;

CREATE OR REPLACE VIEW silver.stg_employees AS
SELECT
    TRIM(employeeid)::INT AS employee_id,
    TRIM(lastname) AS last_name,
    TRIM(firstname) AS first_name,
    TRIM(birthdate)::DATE AS birth_date,
    TRIM(photo) AS photo,
    TRIM(notes) AS notes
FROM bronze.employees;

CREATE OR REPLACE VIEW silver.stg_orderdetails AS
SELECT
    TRIM(orderdetailid)::INT AS orderdetail_id,
    TRIM(orderid)::INT AS order_id,
    TRIM(productid)::INT AS product_id,
    TRIM(quantity)::INT AS quantity
FROM bronze.orderdetails;

CREATE OR REPLACE VIEW silver.stg_orders AS
SELECT
    TRIM(orderid)::INT AS order_id,
    TRIM(customerid)::INT AS customer_id,
    TRIM(employeeid)::INT AS employee_id,
    TRIM(orderdate)::DATE AS order_date,
    TRIM(shipperid)::INT AS shipper_id
FROM bronze.orders;

CREATE OR REPLACE VIEW silver.stg_products AS
SELECT
    TRIM(productid)::INT AS product_id,
    TRIM(productname) AS product_name,
    TRIM(supplierid)::INT AS supplier_id,
    TRIM(categoryid)::INT AS category_id,
    TRIM(unit) AS unit,
    TRIM(price)::NUMERIC(5,2) AS price
FROM bronze.products;

CREATE OR REPLACE VIEW silver.stg_shippers AS
SELECT
    TRIM(shipperid)::INT AS shipper_id,
    TRIM(shippername) AS shipper_name,
    TRIM(phone) AS phone
FROM bronze.shippers;

CREATE OR REPLACE VIEW silver.stg_suppliers AS
SELECT
    TRIM(supplierid)::INT AS supplier_id,
    TRIM(suppliername) AS supplier_name,
    TRIM(contactname) AS contact_name,
    TRIM(address) AS address,
    TRIM(city) AS city,
    TRIM(postalcode) AS postal_code,
    TRIM(country) AS country,
    TRIM(phone) AS phone
FROM bronze.suppliers;
