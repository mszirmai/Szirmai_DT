-- Active: 1790170267664@@127.0.0.1@5432@northwind_dbt
SELECT employee_id, first_name, last_name
FROM {{ref('stg_employees')}}