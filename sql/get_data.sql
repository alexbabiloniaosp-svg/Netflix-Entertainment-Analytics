

-- CARGAR DOCUMENTO DESDE EL DISCO LOCAL
LOAD DATA LOCAL INFILE
'D:/CURSOSALE/PROJECTS/netflix_titles.csv/netflix_titles.csv'
INTO TABLE netflix_titles
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
ESCAPED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(
    show_id,
    type,
    title,
    director,
    cast,
    country,
    date_added,
    release_year,
    rating,
    duration,
    listed_in,
    description
);

SELECT COUNT(*) AS total_registros
FROM netflix_titles;

SELECT *
FROM netflix_titles;


