{{config(
    indexes=[
        {'columns': ['isbn']},
        {'columns': ['user_id']},
        {'columns': ['date_id']},
        {'columns': ['time_id']}
    ]
)}}

SELECT
    {{dbt_utils.generate_surrogate_key([
        'isbn',
        'user_id',
        'rated_at'
    ])}} AS rating_id,
    rating,
    isbn,
    user_id,
    d.date_id,
    t.time_id
FROM {{ref('stg_ratings')}} r
JOIN {{ref('dim_date')}} d ON d.full_date = r.rated_at::DATE
JOIN {{ref('dim_time')}} t ON t.full_time = r.rated_at::TIME
