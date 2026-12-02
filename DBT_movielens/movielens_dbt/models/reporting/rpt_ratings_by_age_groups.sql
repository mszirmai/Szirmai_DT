-- Active: 1790170267664@@127.0.0.1@5432@movielens_dbt
SELECT u.age_group, AVG(r.rating)
FROM {{ref('fact_rating')}} r
JOIN {{ref('dim_user')}} u ON u.user_id = r.user_id
GROUP BY age_group