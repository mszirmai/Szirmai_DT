SELECT
    isbn,
    title,
    author,
    year,
    publisher
FROM {{ref('stg_books')}}