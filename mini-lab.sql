-- Active: 1797077792076@@127.0.0.1@3307@videotheque
-- Active: 1797001059666@@127.0.0.1@3307@mysql
SHOW DATABASES;
CREATE DATABASE videotheque;
SHOW DATABASES;
use videotheque;
CREATE TABLE videotheque (
    id INT AUTO_INCREMENT PRIMARY KEY,
    titre VARCHAR(150) NOT NULL,
    realisateur VARCHAR(100) NOT NULL,
    annee INT NOT NULL,
    genre VARCHAR(50),
    duree_min INT,
    NOTE DECIMAL(3,1),
    vu BOOLEAN DEFAULT FALSE,
    date_ajout DATE
) ;
ALTER TABLE videotheque RENAME TO films;

DESCRIBE films;

INSERT INTO films (titre, realisateur, annee, genre, duree_min, NOTE, vu, date_ajout)
VALUES
('Le Dernier Train','John', 2019, 'Drame', 140, '8.5', '1', '2019-11-05'),
('Robots en folie','Thomas', 2014, 'Action', 140, '5', '0', '2014-11-05'),
('LNuit sur Tanger','John', 2019, 'Drame', 89, '10', '5', '2025-11-05'),
('Le Dernier Train','Jem', 2019, 'Comedie', 140, '8.5', '3', '2020-11-05'),
('La Maison bleue','John', 2017, 'S-F', 110, '4.6', '1', '2017-11-05'),
('Le Dernier Train','Tom', 2021, 'Drame', 140, '8.5', '7', '2021-11-05'),
('Le Dernier Train','Joseph', 2019, 'Drame', 140, '2', '1', '2019-11-05');

INSERT INTO films(titre, realisateur, annee, genre, duree_min, NOTE, vu, date_ajout)
VALUES ('Into paradise', 'franc', 1990, NULL, NULL, NULL, NULL, NULL);
SELECT * FROM films;
SELECT titre FROM films WHERE genre = 'Drame';
SELECT titre, realisateur FROM films WHERE duree_min > 100;

SELECT titre, annee, genre FROM films WHERE genre IS NULL;
SELECT COUNT(*) FROM films;

UPDATE films
SET titre = 'Devil'
WHERE id = 22;

UPDATE films 
SET annee = 2003, genre = 'Thriller'
WHERE titre = 'Into paradise';

DELETE FROM films WHERE id = 27;

CREATE TABLE copie_films AS SELECT * FROM films;
SELECT * FROM copie_films;
UPDATE copie_films SET note = 0;
SELECT * FROM copie_films;
DROP TABLE copie_films;
SHOW TABLES ;

