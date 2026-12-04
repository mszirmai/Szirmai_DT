SELECT
    TRIM(ISBN) AS isbn,
    TRIM(Title) AS title,
    TRIM(Author) AS author,
    TRIM(YEAR)::INT AS year,
    TRIM(Publisher) AS publisher
FROM {{source('bronze','books')}}