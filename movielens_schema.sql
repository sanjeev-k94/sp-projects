-- movielens_schema.sql
-- __define-ocg__ Schema for MovieLens project
CREATE TABLE movies (
    movie_id INT PRIMARY KEY,
    title TEXT,
    release_year INT
);

CREATE TABLE ratings (
    user_id INT,
    movie_id INT,
    rating DECIMAL(2,1),
    rating_timestamp TIMESTAMP,
    PRIMARY KEY (user_id, movie_id)
);

CREATE TABLE users (
    user_id INT PRIMARY KEY,
    gender VARCHAR(10),
    age_group VARCHAR(20),
    occupation VARCHAR(50),
    zipcode VARCHAR(20)
);

CREATE TABLE genres (
    movie_id INT,
    genre TEXT
);

CREATE TABLE tags (
    user_id INT,
    movie_id INT,
    tag TEXT,
    tag_timestamp TIMESTAMP
);
