SELECT
    m.movie_id,
    m.title,
    m.release_year,
    ROUND(AVG(r.rating),2) AS average_rating
    FROM{{ref('fact_rating')}} r
    JOIN {{ref('dim_movie')}} m ON r.movie_id = m.movie_id
    GROUP BY m.movie_id, m.title, m.release_year /*vizualizacia len v pg admine:

    SELECT * FROM dbt_reporting.rpt_movie_rating;
    down there is graph visualizer > graph type, X axis, Y axis*/
    /*FIND DATASET, at least 100k or 1 mil zaznamov*/