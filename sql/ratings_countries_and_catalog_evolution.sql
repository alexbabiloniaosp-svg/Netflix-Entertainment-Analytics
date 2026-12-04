USE netflix_analytics;

-- DISTRIBUCION DE CLASIFICACION DE CONTENIDO
SELECT
    rating,
    COUNT(*) AS cantidad,
    ROUND(COUNT(*) * 100.0 /
        (SELECT COUNT(*) FROM netflix_titles), 2) AS porcentaje
FROM netflix_titles
GROUP BY rating
ORDER BY cantidad DESC;

-- PAISES CON MAYO REPRESENTACION
WITH RECURSIVE country_split AS (
    SELECT
        show_id,
        TRIM(SUBSTRING_INDEX(country, ',', 1)) AS country_name,
        CASE
            WHEN country LIKE '%,%'
            THEN SUBSTRING(country, LOCATE(',', country) + 1)
            ELSE ''
        END AS remaining
    FROM netflix_titles
    WHERE country IS NOT NULL
      AND TRIM(country) <> ''

    UNION ALL

    SELECT
        show_id,
        TRIM(SUBSTRING_INDEX(remaining, ',', 1)),
        CASE
            WHEN remaining LIKE '%,%'
            THEN SUBSTRING(remaining, LOCATE(',', remaining) + 1)
            ELSE ''
        END
    FROM country_split
    WHERE remaining <> ''
)
SELECT
    country_name,
    COUNT(DISTINCT show_id) AS cantidad_titulos
FROM country_split
WHERE country_name <> ''
GROUP BY country_name
ORDER BY cantidad_titulos DESC
LIMIT 10;

-- EVOLUCION DE CATALOGO POR AÑO
SELECT
    release_year,
    COUNT(*) AS cantidad_titulos
FROM netflix_titles
GROUP BY release_year
ORDER BY release_year;


SELECT
    YEAR(STR_TO_DATE(date_added, '%M %d, %Y')) AS anio_agregado,
    COUNT(*) AS cantidad_titulos
FROM netflix_titles
WHERE date_added IS NOT NULL
  AND TRIM(date_added) <> ''
GROUP BY anio_agregado
ORDER BY anio_agregado;
