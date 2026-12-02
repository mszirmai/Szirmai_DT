{{ config(
    indexes=[
        {'columns': ['user_id']},
        {'columns': ['movie_id']},
        {'columns': ['date_id']},
        {'columns': ['time_id']}
    ]
) }}

SELECT rating_id, user_id, movie_id, gdd.date_id,
    gdt.time_id, rating, COUNT(*) OVER(PARTITION BY ssr.movie_id) AS rating_count,
    (rating/5*100)::INT AS rating_percentage
FROM {{ref('stg_ratings')}} ssr
INNER JOIN {{ref('dim_date')}} gdd ON gdd.rated_at = (ssr.rated_at)::DATE
INNER JOIN {{ref('dim_time')}} gdt ON gdt.rated_time = (ssr.rated_at)::TIME

/*dbt build when done; dbt docs generate; dbt docs serve; ...lineage graph is somewhere on the serve*/