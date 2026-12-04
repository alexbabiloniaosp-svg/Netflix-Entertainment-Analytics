-- ANOMALIAS
-- Detectar registros con clasificaciones incorrectas
USE netflix_analytics;
SELECT
    show_id,
    type,
    title,
    rating,
    duration,
    listed_in
FROM netflix_titles
WHERE rating REGEXP '^[0-9]+ min$'
   OR rating LIKE '%,%'
   OR rating IS NULL
   OR TRIM(rating) = '';
   
-- CERO   
SELECT
    show_id,
    type,
    title
FROM netflix_titles
WHERE type IS NULL
   OR TRIM(type) = ''
   OR type NOT IN ('Movie', 'TV Show');
   
SELECT
    show_id,
    type,
    title,
    duration
FROM netflix_titles
WHERE duration IS NULL
   OR TRIM(duration) = '';

-- Revisar posibles duplicados
SELECT
    show_id,
    COUNT(*) AS repeticiones
FROM netflix_titles
GROUP BY show_id
HAVING COUNT(*) > 1;

-- Revisar valores extremos de los años
SELECT
    MIN(release_year) AS anio_minimo,
    MAX(release_year) AS anio_maximo,
    AVG(release_year) AS promedio_anio
FROM netflix_titles;

-- CEROOO
SELECT
    show_id,
    title,
    release_year,
    date_added
FROM netflix_titles
WHERE release_year < 1900
   OR release_year > 2026
ORDER BY release_year;
   