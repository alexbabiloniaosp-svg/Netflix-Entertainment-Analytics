USE netflix_analytics;
-- PORCENTAJES SEGÚN EL TIPO DE PELICULA
SELECT
    type,
    COUNT(*) AS cantidad,
    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*) FROM netflix_titles),
        2
    ) AS porcentaje
FROM netflix_titles
GROUP BY type
ORDER BY cantidad DESC;

-- REVISAR ESPACIOS VACIOS NULL OR TRIM (valores faltantes)
SELECT
    COUNT(*) AS total_registros,
   
    SUM(title IS NULL OR TRIM(title) = '') AS title_vacios,
    SUM(director IS NULL OR TRIM(director) = '') AS director_vacios,
    SUM(country IS NULL OR TRIM(country) = '') AS country_vacios,
    SUM(cast IS NULL OR TRIM(cast) = '') AS cast_vacios,
    SUM(rating IS NULL OR TRIM(rating) = '') AS rating_vacios,
    SUM(duration IS NULL OR TRIM(duration) = '') AS duration_vacios
FROM netflix_titles;

-- REVISAR LAS CLASIFICACIONES DE CONTENIDO
SELECT
    rating,
    COUNT(*) AS cantidad
FROM netflix_titles
GROUP BY rating
ORDER BY cantidad DESC;

