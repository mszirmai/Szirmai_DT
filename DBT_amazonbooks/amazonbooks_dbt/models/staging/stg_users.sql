SELECT
    TRIM(UserId)::INT AS user_id,
    TRIM(fName) AS first_name,
    TRIM(lName) AS last_name,
    TRIM(age)::INT AS age,
    TRIM(gender) AS gender,
    TRIM(occupationId)::INT AS occupation_id,
    TRIM(educationId)::INT AS education_id
FROM{{source('bronze','users')}}