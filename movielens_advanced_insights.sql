-- movielens_advanced_insights.sql
SELECT m.title, AVG(r.rating) AS avg_rating, COUNT(*) AS total_reviews
FROM ratings r
JOIN movies m ON r.movie_id = m.movie_id
GROUP BY m.title
HAVING AVG(r.rating) > 4 AND COUNT(*) > 100
ORDER BY avg_rating DESC;

SELECT g.genre, m.title, ROUND(AVG(r.rating), 2) AS avg_score
FROM genres g
JOIN ratings r ON g.movie_id = r.movie_id
JOIN movies m ON g.movie_id = m.movie_id
GROUP BY g.genre, m.title
ORDER BY g.genre, avg_score DESC;

SELECT EXTRACT(YEAR FROM r.rating_timestamp) AS year,
       ROUND(AVG(r.rating), 2) AS avg_rating
FROM ratings r
GROUP BY year
ORDER BY year;
