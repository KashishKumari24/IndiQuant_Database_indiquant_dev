CREATE DATABASE indiquant_dev;

DROP TABLE IF EXISTS users;

CREATE TABLE users (
    id INT PRIMARY KEY,
    name VARCHAR(100),
    username VARCHAR(100)
);

INSERT INTO users (id, name, username)
VALUES
(1, 'Kashish', 'kash_01'),
(2, 'Rahul', 'rahul_02'),
(3, 'Aman', 'aman_03'),
(4, 'Priya', 'priya_04'),
(5, 'Sneha', 'sneha_05');

DROP TABLE IF EXISTS tournaments;

CREATE TABLE tournaments (
    id INT PRIMARY KEY,
    tournament_name VARCHAR(100),
    game VARCHAR(100)
);

INSERT INTO tournaments (id, tournament_name, game)
VALUES
(1, 'BGMI Championship', 'BGMI'),
(2, 'Valorant Cup', 'Valorant'),
(3, 'Free Fire Clash', 'Free Fire'),
(4, 'COD League', 'Call of Duty'),
(5, 'PUBG Masters', 'PUBG');

DROP TABLE IF EXISTS submissions;

CREATE TABLE submissions (
    id INT PRIMARY KEY,
    user_id INT,
    tournament_id INT
);

INSERT INTO submissions (id, user_id, tournament_id)
VALUES
(1, 1, 1),
(2, 2, 2),
(3, 3, 3),
(4, 4, 4),
(5, 5, 5);

SELECT * FROM users;
SELECT * FROM tournaments;
SELECT * FROM submissions;

SELECT * FROM tournaments
ORDER BY tournament_name ASC;

SELECT * FROM users
ORDER BY id DESC;

SELECT 
    id,
    name,
    RANK() OVER (ORDER BY id DESC) AS ranking
FROM users;

SELECT 
    id,
    name,
    username,
    RANK() OVER (ORDER BY id DESC) AS leaderboard_rank
FROM users;

SELECT * FROM users
ORDER BY id DESC;

