SELECT
    TRIM(ISBN) AS isbn,
    TRIM(UserId)::INT AS user_id,
    TRIM(rating)::NUMERIC(2,1) AS rating,
    TRIM(datetime)::TIMESTAMP AS rated_at
FROM {{source('bronze','ratings')}}