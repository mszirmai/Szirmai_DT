SELECT
    TRIM(id)::INT AS genre_movie_id,
    TRIM(id)::INT AS movie_id,
    TRIM(id)::INT AS genre_id
FROM {{source('bronze','genres_movies')}}