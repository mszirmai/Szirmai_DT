-- Active: 1790170267664@@127.0.0.1@5432@amazonbooks_dbt
\SET ON_ERROR_STOP on \encoding UTF8

CREATE SCHEMA IF NOT EXISTS bronze;

CREATE TABLE IF NOT EXISTS bronze.books(
    ISBN TEXT,
    Title TEXT,
    Author TEXT,
    Year TEXT,
    Publisher TEXT,
    _source_file TEXT DEFAULT 'books.csv',
    _loaded_at TIMESTAMPTZ DEFAULT now()
);

CREATE TABLE IF NOT EXISTS bronze.education_levels(
    educationId TEXT,
    name TEXT,
    _source_file TEXT DEFAULT 'education_levels.csv',
    _loaded_at TIMESTAMPTZ DEFAULT now()
);

CREATE TABLE IF NOT EXISTS bronze.occupations(
    occupationId TEXT,
    name TEXT,
    _source_file TEXT DEFAULT 'occupations.csv',
    _loaded_at TIMESTAMPTZ DEFAULT now()
);

CREATE TABLE IF NOT EXISTS bronze.ratings(
    ISBN TEXT,
    UserID TEXT,
    rating TEXT,
    datetime TEXT,
    _source_file TEXT DEFAULT 'ratings.csv',
    _loaded_at TIMESTAMPTZ DEFAULT now()
);

CREATE TABLE IF NOT EXISTS bronze.users(
    UserID TEXT,
    fName TEXT,
    lName TEXT,
    age TEXT,
    gender TEXT,
    occupationId TEXT,
    educationId TEXT,
    _source_file TEXT DEFAULT 'users.csv',
    _loaded_at TIMESTAMPTZ DEFAULT now()
);


BEGIN;

TRUNCATE
    bronze.books,
    bronze.education_levels,
    bronze.occupations,
    bronze.ratings,
    bronze.users;

\COPY bronze.books(ISBN, Title, Author, Year, Publisher) FROM 'data/books.csv' WITH (FORMAT CSV, HEADER TRUE)
\COPY bronze.education_levels(educationID, name) FROM 'data/education_levels.csv' WITH (FORMAT CSV, HEADER TRUE)
\COPY bronze.occupations(occupationId, name) FROM 'data/occupations.csv' WITH (FORMAT CSV, HEADER TRUE)
\COPY bronze.ratings(ISBN, UserID, rating, datetime) FROM 'data/ratings.csv' WITH (FORMAT CSV, HEADER TRUE)
\COPY bronze.users(UserID, fName, lName, age, gender, occupationId, educationId) FROM 'data/users.csv' WITH (FORMAT CSV, HEADER TRUE)

COMMIT;