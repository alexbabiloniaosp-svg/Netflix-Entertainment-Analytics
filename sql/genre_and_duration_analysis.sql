USE netflix_analytics;
-- GENEROS CON MAYOR PRESENTACION
WITH RECURSIVE genre_split AS (
    SELECT
        show_id,
        TRIM(SUBSTRING_INDEX(listed_in, ',', 1)) AS genre_name,
        CASE
            WHEN listed_in LIKE '%,%'
            THEN SUBSTRING(listed_in, LOCATE(',', listed_in) + 1)
            ELSE ''
        END AS remaining
    FROM netflix_titles
    WHERE listed_in IS NOT NULL
      AND TRIM(listed_in) <> ''

    UNION ALL

    SELECT
        show_id,
        TRIM(SUBSTRING_INDEX(remaining, ',', 1)),
        CASE
            WHEN remaining LIKE '%,%'
            THEN SUBSTRING(remaining, LOCATE(',', remaining) + 1)
            ELSE ''
        END
    FROM genre_split
    WHERE remaining <> ''
)
SELECT
    genre_name,
    COUNT(DISTINCT show_id) AS cantidad_titulos
FROM genre_split
WHERE genre_name <> ''
GROUP BY genre_name
ORDER BY cantidad_titulos DESC
LIMIT 10;

-- DURACION DE PELICULAS Y SERIES
SELECT
    AVG(CAST(REPLACE(duration, ' min', '') AS DECIMAL(10,2))) AS promedio_minutos,
    MIN(CAST(REPLACE(duration, ' min', '') AS UNSIGNED)) AS minimo_minutos,
    MAX(CAST(REPLACE(duration, ' min', '') AS UNSIGNED)) AS maximo_minutos
FROM netflix_titles
WHERE type = 'Movie'
  AND duration REGEXP '^[0-9]+ min$';
  
SELECT
    AVG(CAST(SUBSTRING_INDEX(duration, ' ', 1) AS DECIMAL(10,2))) AS promedio_temporadas,
    MIN(CAST(SUBSTRING_INDEX(duration, ' ', 1) AS UNSIGNED)) AS minimo_temporadas,
    MAX(CAST(SUBSTRING_INDEX(duration, ' ', 1) AS UNSIGNED)) AS maximo_temporadas
FROM netflix_titles
WHERE type = 'TV Show'
  AND duration REGEXP '^[0-9]+ Season';