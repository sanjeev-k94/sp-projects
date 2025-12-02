-- movielens_analysis.sql
SELECT m.title, COUNT(r.rating) AS total_ratings
FROM movies m
JOIN ratings r ON m.movie_id = r.movie_id
GROUP BY m.title
ORDER BY total_ratings DESC
LIMIT 10;

SELECT m.title, ROUND(AVG(r.rating), 2) AS avg_rating
FROM movies m
JOIN ratings r ON m.movie_id = r.movie_id
GROUP BY m.title
ORDER BY avg_rating DESC;

SELECT age_group, ROUND(AVG(r.rating), 2) AS avg_user_rating
FROM users u
JOIN ratings r ON u.user_id = r.user_id
GROUP BY age_group
ORDER BY avg_user_rating DESC;

SELECT g.genre, COUNT(*) AS total_movies
FROM genres g
GROUP BY g.genre
ORDER BY total_movies DESC;
