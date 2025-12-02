-- movielens_load_clean.sql
INSERT INTO movies VALUES
(1, 'Toy Story', 1995),
(2, 'Jumanji', 1995),
(3, 'Grumpier Old Men', 1995);

UPDATE movies
SET release_year = 2000
WHERE release_year IS NULL;

DELETE FROM ratings
WHERE rating NOT BETWEEN 0 AND 5;

WITH cleaned AS (
    SELECT movie_id AS varOcg, rating
    FROM ratings
    WHERE rating >= 3
)
SELECT * FROM cleaned;
