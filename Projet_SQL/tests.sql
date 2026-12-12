-- =====================================================================
-- Cinémas de Dijon - contre-exemples
-- Chaque bloc commence par une ligne :
--     -- @refuse <libellé>    l'instruction doit être refusée par une contrainte
--     -- @accepte <libellé>   l'instruction doit être acceptée
-- Le vérificateur exécute chaque bloc après seed.sql, puis l'annule.
-- Au moins 6 @refuse, et des @accepte pour les cas limites valides.
-- =====================================================================

-- certains teste ne sont pas effectué car ils sont directement implémenté dans le schéma de la base de données. 

-- Cinéma

-- @accepte Un cinéma avec un nom, sans salle ni séance, est valide.
INSERT INTO cinema (nom) VALUES ('Cinéma de test');

-- @refuse Un cinéma sans nom.
INSERT INTO cinema (nom) VALUES (NULL);

-- @refuse Deux cinémas ne peuvent pas porter le même nom.
INSERT INTO cinema (nom) VALUES ('Cinéma de test');
INSERT INTO cinema (nom) VALUES ('Cinéma de test'); -- pas nécessaire car l.15 on ajoute déjà un cinéma avec ce nom, mais c'est pour tester la contrainte d'unicité.

-- Genre

-- @refuse Un genre sans nom.
INSERT INTO genre (nom) VALUES (NULL);

-- @refuse Deux genres ne peuvent pas porter le même nom.
INSERT INTO genre (nom) VALUES ('Comédie');
INSERT INTO genre (nom) VALUES ('Comédie');


-- Salle

-- @accepte Une salle complète et valide.

INSERT INTO salle (id_cinema, nom, capacite)
SELECT id_cinema, 'Salle de test', 100
FROM cinema;

-- @accepte Une salle d'une seule place est valide.
INSERT INTO salle (id_cinema, nom, capacite)
SELECT id_cinema, 'Salle de test', 1
FROM cinema;

-- @refuse Une salle sans nom.
INSERT INTO salle (id_cinema, nom, capacite)
SELECT id_cinema, NULL, 100
FROM cinema; 

-- @refuse La capacité d'une salle ne peut pas être égale à 0.
INSERT INTO salle (id_cinema, nom, capacite)
SELECT id_cinema, 'Salle de test', 0
FROM cinema;

-- @refuse La capacité d'une salle ne peut pas être négative.
INSERT INTO salle (id_cinema, nom, capacite)
SELECT id_cinema, 'Salle de test', -1
FROM cinema; 

-- @refuse Une salle appartient forcément à un cinéma existant.
INSERT INTO salle (id_cinema, nom, capacite)

-- @accepte Une séance à prix inconnu reste programmée.
VALUES (NULL, 'Salle de test', 100);

-- @refuse Deux salles d'un même cinéma ne peuvent pas avoir le même nom.
INSERT INTO salle (id_cinema, nom, capacite)
SELECT id_cinema, nom, capacite
FROM salle; 

-- Film

-- @accepte Un film complet et valide.
INSERT INTO film (titre, id_genre, duree_min)
SELECT 'Film de test', id_genre, 120
FROM genre; 

-- @accepte Un film d'une minute est valide.
INSERT INTO film (titre, id_genre, duree_min)
SELECT 'Film de test', id_genre, 1
FROM genre; 

-- @refuse Un film sans titre.
INSERT INTO film (titre, id_genre, duree_min)
SELECT NULL, id_genre, 120
FROM genre; 

-- @refuse Deux films ne peuvent pas avoir le même titre.
INSERT INTO film (titre, id_genre, duree_min)
SELECT titre, id_genre, duree_min
FROM film; 

-- @refuse Un film sans genre.
INSERT INTO film (titre, id_genre, duree_min)
VALUES ('Film de test', NULL, 120);

-- @refuse Un film ne peut pas avoir un genre inexistant.
INSERT INTO film (titre, id_genre, duree_min)
VALUES ('Film de test', -1, 120);

-- @refuse Un film sans durée.
INSERT INTO film (titre, id_genre, duree_min)
SELECT 'Film de test', id_genre, NULL
FROM genre;

-- @refuse La durée d'un film ne peut pas être égale à 0.
INSERT INTO film (titre, id_genre, duree_min)
SELECT 'Film de test', id_genre, 0
FROM genre; 

-- @refuse La durée d'un film ne peut pas être négative.
INSERT INTO film (titre, id_genre, duree_min)
SELECT 'Film de test', id_genre, -1
FROM genre; 

-- Séance : 

-- @accepte Une séance à prix inconnu reste programmée.
INSERT INTO seance (id_salle, id_film, debut, places_vendues, prix)
VALUES ((SELECT id_salle FROM salle ORDER BY id_salle LIMIT 1),
        (SELECT id_film FROM film),
        '2099-01-01 20:00:00', 0, NULL);

-- @accepte Une séance gratuite est valide.
INSERT INTO seance (id_salle, id_film, debut, places_vendues, prix)
VALUES ((SELECT id_salle FROM salle),
        (SELECT id_film FROM film),
        '2099-01-01 20:00:00', 0, 0);

-- @accepte Une séance peut vendre autant de places que la capacité de la salle.
INSERT INTO seance (id_salle, id_film, debut, places_vendues, prix)
SELECT s.id_salle, f.id_film, '2099-01-01 20:00:00', s.capacite, 10.50
FROM (SELECT id_salle, capacite FROM salle) s,
    (SELECT id_film FROM film) f;

-- @refuse Une séance ne peut pas se dérouler dans une salle inexistante.
INSERT INTO seance (id_salle, id_film, debut, places_vendues, prix)
VALUES (-1,
        (SELECT id_film FROM film),
        '2099-01-01 20:00:00', 0, 10.50);

-- @refuse Une séance sans film.
INSERT INTO seance (id_salle, id_film, debut, places_vendues, prix)
VALUES ((SELECT id_salle FROM salle),
        NULL,
        '2099-01-01 20:00:00', 0, 10.50);

-- @refuse Une séance ne peut pas projeter un film inexistant.
INSERT INTO seance (id_salle, id_film, debut, places_vendues, prix)
VALUES ((SELECT id_salle FROM salle),
        -1,
        '2099-01-01 20:00:00', 0, 10.50);

-- @refuse Une séance sans date ni heure de début.
INSERT INTO seance (id_salle, id_film, debut, places_vendues, prix)
VALUES ((SELECT id_salle FROM salle),
        (SELECT id_film FROM film),
        NULL, 0, 10.50);

-- @refuse Le prix, s'il est renseigné, ne peut pas être négatif.
INSERT INTO seance (id_salle, id_film, debut, places_vendues, prix)
VALUES ((SELECT id_salle FROM salle),
        (SELECT id_film FROM film),
        '2099-01-01 20:00:00', 0, -10.50);

-- @refuse Le nombre de places vendues ne peut pas être NULL.
INSERT INTO seance (id_salle, id_film, debut, places_vendues, prix)
VALUES ((SELECT id_salle FROM salle),
        (SELECT id_film FROM film),
        '2099-01-01 20:00:00', NULL, 10.50);

-- @refuse Le nombre de places vendues ne peut pas être négatif.
INSERT INTO seance (id_salle, id_film, debut, places_vendues, prix)
VALUES ((SELECT id_salle FROM salle),
        (SELECT id_film FROM film),
        '2099-01-01 20:00:00', -1, 10.50);

