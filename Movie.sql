create database movie;
use movie;
CREATE TABLE Users (
    user_id INTEGER PRIMARY KEY,
    name varchar(50) NOT NULL,
    age INTEGER
);

CREATE TABLE Movies (
    movie_id INTEGER PRIMARY KEY,
    title varchar(80) NOT NULL,
    genre varchar(80)
);

CREATE TABLE Ratings (
    user_id INTEGER,
    movie_id INTEGER,
    rating REAL CHECK (rating BETWEEN 1 AND 5),
    PRIMARY KEY (user_id, movie_id),
    FOREIGN KEY (user_id) REFERENCES Users(user_id),
    FOREIGN KEY (movie_id) REFERENCES Movies(movie_id)
);

CREATE TABLE Watch_History (
    user_id INTEGER,
    movie_id INTEGER,
    watch_date DATE,
    FOREIGN KEY (user_id) REFERENCES Users(user_id),
    FOREIGN KEY (movie_id) REFERENCES Movies(movie_id)
);
-- Users
INSERT INTO Users VALUES 
(1, 'Ashwitha', 21), (2, 'honey', 20), (3, 'raveena', 18), 
(4, 'varshitha', 30), (5, 'harini', 22);

-- Movies
INSERT INTO Movies VALUES 
(1, 'Mayabazar', 'Fantasy'),
(2, 'Eega', 'Fantasy/Sci-Fi'),
(3, 'Geethanjali', 'Romance'),
(4, 'Siva', 'Crime/Action'),
(5, 'Pokiri', 'Crime/Action'),
(6, 'Aditya 369', 'Sci-Fi'),
(7, 'Fidaa', 'Romance'),
(8, 'Mahanati', 'Drama'),
(9, 'Baahubali: The Beginning', 'Action');

-- Ratings (1-5 scale)
INSERT INTO Ratings VALUES 
(1,1,4.5), (1,2,5.0), (1,6,4.8), (1,3,3.0),
(2,1,4.0), (2,2,4.5), (2,4,5.0), (2,5,4.8),
(3,1,5.0), (3,6,4.5), (3,2,4.8),
(4,3,5.0), (4,7,4.5), (4,8,4.0),
(5,1,4.5), (5,2,5.0), (5,6,5.0), (5,9,4.0);

-- Watch History (some recent watches for trending detection)
INSERT INTO Watch_History VALUES 
(1,1,'2025-01-15'), (1,2,'2025-02-01'), (1,6,'2025-03-10'), (1,9,'2025-04-05'),
(2,4,'2025-01-20'), (2,5,'2025-02-05'), (2,9,'2025-04-06'),
(3,1,'2025-03-01'), (3,9,'2025-04-07'),
(4,3,'2025-01-10'), (4,7,'2025-02-15'),
(5,9,'2025-04-08'), (5,2,'2025-04-10');
 use movie;
SELECT m.title, AVG(r.rating) AS avg_rating
FROM Movies m
JOIN Ratings r ON m.movie_id = r.movie_id
GROUP BY m.title
ORDER BY avg_rating DESC;


SELECT m.genre, COUNT(*) AS watch_count
FROM Movies m
JOIN Watch_History w ON m.movie_id = w.movie_id
GROUP BY m.genre
ORDER BY watch_count DESC;

SELECT u.name, COUNT(w.movie_id) AS movies_watched
FROM Users u
LEFT JOIN Watch_History w ON u.user_id = w.user_id
GROUP BY u.name
ORDER BY movies_watched DESC;

SELECT m.title, COUNT(*) AS recent_views
FROM Movies m
JOIN Watch_History w ON m.movie_id = w.movie_id
WHERE w.watch_date >= '2025-04-01'
GROUP BY m.title
ORDER BY recent_views DESC;

SELECT DISTINCT title
FROM Movies
WHERE movie_id IN (
    SELECT movie_id
    FROM Ratings
    WHERE rating >= 4
)
AND movie_id NOT IN (
    SELECT movie_id
    FROM Ratings
    WHERE user_id = 1
);