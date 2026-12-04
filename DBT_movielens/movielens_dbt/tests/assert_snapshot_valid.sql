-- Active: 1790170267664@@127.0.0.1@5432@movielens_dbt
SELECT
    user_id,
    dbt_scd_id,
    dbt_valid_from,
    dbt_valid_to
FROM {{ ref('snap_users') }}
WHERE dbt_valid_to < dbt_valid_from