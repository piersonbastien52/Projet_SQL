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

-- @accepte Un cinéma avec un nom, une adresse et sa première salle est valide.
WITH nouveau AS (
    INSERT INTO cinema (nom, adresse)
    VALUES ('Cinéma de test', '1 rue du Test, 21000 Dijon')
    RETURNING id_cinema
)
INSERT INTO salle (id_cinema, nom, capacite)
SELECT id_cinema, 'Salle 1', 100 FROM nouveau;
SET CONSTRAINTS ALL IMMEDIATE;

-- @accepte Une adresse de 100 caractères est valide.
WITH nouveau AS (
    INSERT INTO cinema (nom, adresse)
    VALUES ('Cinéma de test 2', repeat('a', 100))
    RETURNING id_cinema
)
INSERT INTO salle (id_cinema, nom, capacite)
SELECT id_cinema, 'Salle 1', 10 FROM nouveau;
SET CONSTRAINTS ALL IMMEDIATE;

-- @refuse Un cinéma sans aucune salle est refusé à la validation.
INSERT INTO cinema (nom, adresse)
VALUES ('Cinéma sans salle', '2 rue du Test, 21000 Dijon');
SET CONSTRAINTS ALL IMMEDIATE;

-- @refuse Un cinéma sans nom.
INSERT INTO cinema (nom, adresse)
VALUES (NULL, '1 rue du Test, 21000 Dijon');

-- @refuse Un cinéma sans adresse.
INSERT INTO cinema (nom, adresse)
VALUES ('Cinéma de test', NULL);

-- @refuse Deux cinémas ne peuvent pas porter le même nom.
INSERT INTO cinema (nom, adresse)
SELECT nom, '1 rue du Test, 21000 Dijon'
FROM cinema ORDER BY id_cinema LIMIT 1;

-- @refuse Deux cinémas ne peuvent pas avoir la même adresse.
INSERT INTO cinema (nom, adresse)
SELECT 'Cinéma de test', adresse
FROM cinema ORDER BY id_cinema LIMIT 1;

-- Genre

-- @accepte Un genre avec un nom est valide.
INSERT INTO genre (nom) VALUES ('Genre de test');

-- @refuse Un genre sans nom.
INSERT INTO genre (nom) VALUES (NULL);

-- @refuse Deux genres ne peuvent pas porter le même nom.
INSERT INTO genre (nom)
SELECT nom FROM genre ORDER BY id_genre LIMIT 1;


-- Salle

-- @accepte Une salle complète et valide.
INSERT INTO salle (id_cinema, nom, capacite)
SELECT id_cinema, 'Salle de test', 100
FROM cinema ORDER BY id_cinema LIMIT 1;

-- @accepte Une salle d'une seule place est valide (cas limite : capacité = 1).
INSERT INTO salle (id_cinema, nom, capacite)
SELECT id_cinema, 'Salle de test', 1
FROM cinema ORDER BY id_cinema LIMIT 1;

-- @accepte Deux cinémas différents peuvent avoir une salle du même nom.
WITH nouveau AS (
    INSERT INTO cinema (nom, adresse)
    VALUES ('Cinéma de test', '1 rue du Test, 21000 Dijon')
    RETURNING id_cinema
)
INSERT INTO salle (id_cinema, nom, capacite)
SELECT nouveau.id_cinema,
    (SELECT nom FROM salle ORDER BY id_salle LIMIT 1),
    100
FROM nouveau;
SET CONSTRAINTS ALL IMMEDIATE;

-- @refuse Une salle sans nom.
INSERT INTO salle (id_cinema, nom, capacite)
SELECT id_cinema, NULL, 100
FROM cinema ORDER BY id_cinema LIMIT 1;

-- @refuse Une salle sans capacité.
INSERT INTO salle (id_cinema, nom, capacite)
SELECT id_cinema, 'Salle de test', NULL
FROM cinema ORDER BY id_cinema LIMIT 1;

-- @refuse La capacité d'une salle ne peut pas être égale à 0.
INSERT INTO salle (id_cinema, nom, capacite)
SELECT id_cinema, 'Salle de test', 0
FROM cinema ORDER BY id_cinema LIMIT 1;

-- @refuse La capacité d'une salle ne peut pas être négative.
INSERT INTO salle (id_cinema, nom, capacite)
SELECT id_cinema, 'Salle de test', -1
FROM cinema ORDER BY id_cinema LIMIT 1;

-- @refuse Une salle appartient forcément à un cinéma.
INSERT INTO salle (id_cinema, nom, capacite)
VALUES (NULL, 'Salle de test', 100);

-- @refuse Une salle ne peut pas appartenir à un cinéma inexistant.
INSERT INTO salle (id_cinema, nom, capacite)
VALUES (-1, 'Salle de test', 100);

-- @refuse Deux salles d'un même cinéma ne peuvent pas avoir le même nom.
INSERT INTO salle (id_cinema, nom, capacite)
SELECT id_cinema, nom, capacite
FROM salle ORDER BY id_salle LIMIT 1;


-- Film

-- @accepte Un film complet et valide.
INSERT INTO film (titre, id_genre, duree_min, annee_de_sortie, code_CCD)
SELECT 'Film de test', id_genre, 120, 2020, 'TST001'
FROM genre ORDER BY id_genre LIMIT 1;

-- @accepte Un film d'une minute est valide (cas limite : durée = 1).
INSERT INTO film (titre, id_genre, duree_min, annee_de_sortie, code_CCD)
SELECT 'Film de test', id_genre, 1, 2020, 'TST001'
FROM genre ORDER BY id_genre LIMIT 1;

-- @accepte Un film sorti en 1888 est valide (cas limite : première année).
INSERT INTO film (titre, id_genre, duree_min, annee_de_sortie, code_CCD)
SELECT 'Film de test', id_genre, 120, 1888, 'TST001'
FROM genre ORDER BY id_genre LIMIT 1;

-- @accepte Plusieurs films peuvent partager le même genre.
INSERT INTO film (titre, id_genre, duree_min, annee_de_sortie, code_CCD)
SELECT v.titre, g.id_genre, 100, 2020, v.code
FROM (SELECT id_genre FROM genre ORDER BY id_genre LIMIT 1) g,
    (VALUES ('Film de test A', 'TST001'),
    ('Film de test B', 'TST002')) AS v(titre, code);

-- @refuse Un film sans titre.
INSERT INTO film (titre, id_genre, duree_min, annee_de_sortie, code_CCD)
SELECT NULL, id_genre, 120, 2020, 'TST001'
FROM genre ORDER BY id_genre LIMIT 1;

-- @refuse Deux films ne peuvent pas avoir le même titre.
INSERT INTO film (titre, id_genre, duree_min, annee_de_sortie, code_CCD)
SELECT titre, id_genre, 120, 2020, 'TST001'
FROM film ORDER BY id_film LIMIT 1;

-- @refuse Un film sans genre.
INSERT INTO film (titre, id_genre, duree_min, annee_de_sortie, code_CCD)
VALUES ('Film de test', NULL, 120, 2020, 'TST001');

-- @refuse Un film ne peut pas avoir un genre inexistant.
INSERT INTO film (titre, id_genre, duree_min, annee_de_sortie, code_CCD)
VALUES ('Film de test', -1, 120, 2020, 'TST001');

-- @refuse Un film sans durée.
INSERT INTO film (titre, id_genre, duree_min, annee_de_sortie, code_CCD)
SELECT 'Film de test', id_genre, NULL, 2020, 'TST001'
FROM genre ORDER BY id_genre LIMIT 1;

-- @refuse La durée d'un film ne peut pas être égale à 0.
INSERT INTO film (titre, id_genre, duree_min, annee_de_sortie, code_CCD)
SELECT 'Film de test', id_genre, 0, 2020, 'TST001'
FROM genre ORDER BY id_genre LIMIT 1;

-- @refuse La durée d'un film ne peut pas être négative.
INSERT INTO film (titre, id_genre, duree_min, annee_de_sortie, code_CCD)
SELECT 'Film de test', id_genre, -1, 2020, 'TST001'
FROM genre ORDER BY id_genre LIMIT 1;

-- @refuse Un film sans année de sortie.
INSERT INTO film (titre, id_genre, duree_min, annee_de_sortie, code_CCD)
SELECT 'Film de test', id_genre, 120, NULL, 'TST001'
FROM genre ORDER BY id_genre LIMIT 1;

-- @refuse Un film ne peut pas être sorti avant 1888.
INSERT INTO film (titre, id_genre, duree_min, annee_de_sortie, code_CCD)
SELECT 'Film de test', id_genre, 120, 1887, 'TST001'
FROM genre ORDER BY id_genre LIMIT 1;

-- @refuse Un film sans code CCD.
INSERT INTO film (titre, id_genre, duree_min, annee_de_sortie, code_CCD)
SELECT 'Film de test', id_genre, 120, 2020, NULL
FROM genre ORDER BY id_genre LIMIT 1;

-- @refuse Deux films ne peuvent pas avoir le même code CCD.
INSERT INTO film (titre, id_genre, duree_min, annee_de_sortie, code_CCD)
SELECT 'Film de test', id_genre, 120, 2020, (SELECT code_CCD FROM film ORDER BY id_film LIMIT 1)
FROM genre ORDER BY id_genre LIMIT 1;

-- @refuse Un code CCD ne peut pas dépasser 6 caractères.
INSERT INTO film (titre, id_genre, duree_min, annee_de_sortie, code_CCD)
SELECT 'Film de test', id_genre, 120, 2020, 'TST0001'
FROM genre ORDER BY id_genre LIMIT 1;


-- Séance : valeurs de colonnes

-- @accepte Une séance complète et valide.
INSERT INTO seance (id_salle, id_film, debut, places_vendues, prix)
VALUES ((SELECT id_salle FROM salle ORDER BY id_salle LIMIT 1),
        (SELECT id_film FROM film ORDER BY id_film LIMIT 1),
        '2099-01-01 20:00:00', 0, 10.50);

-- @accepte Une séance à prix inconnu (à confirmer) reste programmée.
INSERT INTO seance (id_salle, id_film, debut, places_vendues, prix)
VALUES ((SELECT id_salle FROM salle ORDER BY id_salle LIMIT 1),
        (SELECT id_film FROM film ORDER BY id_film LIMIT 1),
        '2099-01-01 20:00:00', 0, NULL);

-- @accepte Une séance gratuite est valide (cas limite : prix = 0).
INSERT INTO seance (id_salle, id_film, debut, places_vendues, prix)
VALUES ((SELECT id_salle FROM salle ORDER BY id_salle LIMIT 1),
        (SELECT id_film FROM film ORDER BY id_film LIMIT 1),
        '2099-01-01 20:00:00', 0, 0);

-- @accepte Si le nombre de places vendues est omis, il vaut 0 par défaut.
INSERT INTO seance (id_salle, id_film, debut, prix)
VALUES ((SELECT id_salle FROM salle ORDER BY id_salle LIMIT 1),
        (SELECT id_film FROM film ORDER BY id_film LIMIT 1),
        '2099-01-01 20:00:00', 10.50);

-- @accepte Une séance passée est valide (passée, en cours ou à venir se déduit de la date).
INSERT INTO seance (id_salle, id_film, debut, places_vendues, prix)
VALUES ((SELECT id_salle FROM salle ORDER BY id_salle LIMIT 1),
        (SELECT id_film FROM film ORDER BY id_film LIMIT 1),
        '2000-01-01 20:00:00', 0, 10.50);

-- @accepte Une séance peut vendre autant de places que la capacité de la salle.
INSERT INTO seance (id_salle, id_film, debut, places_vendues, prix)
SELECT s.id_salle, f.id_film, '2099-01-01 20:00:00', s.capacite, 10.50
FROM (SELECT id_salle, capacite FROM salle ORDER BY id_salle LIMIT 1) s,
    (SELECT id_film FROM film ORDER BY id_film LIMIT 1) f;

-- @refuse Une séance sans salle.
INSERT INTO seance (id_salle, id_film, debut, places_vendues, prix)
VALUES (NULL,
        (SELECT id_film FROM film ORDER BY id_film LIMIT 1),
        '2099-01-01 20:00:00', 0, 10.50);

-- @refuse Une séance ne peut pas se dérouler dans une salle inexistante.
INSERT INTO seance (id_salle, id_film, debut, places_vendues, prix)
VALUES (-1,
        (SELECT id_film FROM film ORDER BY id_film LIMIT 1),
        '2099-01-01 20:00:00', 0, 10.50);

-- @refuse Une séance sans film.
INSERT INTO seance (id_salle, id_film, debut, places_vendues, prix)
VALUES ((SELECT id_salle FROM salle ORDER BY id_salle LIMIT 1),
        NULL,
        '2099-01-01 20:00:00', 0, 10.50);

-- @refuse Une séance ne peut pas projeter un film inexistant.
INSERT INTO seance (id_salle, id_film, debut, places_vendues, prix)
VALUES ((SELECT id_salle FROM salle ORDER BY id_salle LIMIT 1),
        -1,
        '2099-01-01 20:00:00', 0, 10.50);

-- @refuse Une séance sans date ni heure de début.
INSERT INTO seance (id_salle, id_film, debut, places_vendues, prix)
VALUES ((SELECT id_salle FROM salle ORDER BY id_salle LIMIT 1),
        (SELECT id_film FROM film ORDER BY id_film LIMIT 1),
        NULL, 0, 10.50);

-- @refuse Le prix, s'il est renseigné, ne peut pas être négatif.
INSERT INTO seance (id_salle, id_film, debut, places_vendues, prix)
VALUES ((SELECT id_salle FROM salle ORDER BY id_salle LIMIT 1),
        (SELECT id_film FROM film ORDER BY id_film LIMIT 1),
        '2099-01-01 20:00:00', 0, -10.50);

-- @refuse Le nombre de places vendues ne peut pas être NULL.
INSERT INTO seance (id_salle, id_film, debut, places_vendues, prix)
VALUES ((SELECT id_salle FROM salle ORDER BY id_salle LIMIT 1),
        (SELECT id_film FROM film ORDER BY id_film LIMIT 1),
        '2099-01-01 20:00:00', NULL, 10.50);

-- @refuse Le nombre de places vendues ne peut pas être négatif.
INSERT INTO seance (id_salle, id_film, debut, places_vendues, prix)
VALUES ((SELECT id_salle FROM salle ORDER BY id_salle LIMIT 1),
        (SELECT id_film FROM film ORDER BY id_film LIMIT 1),
        '2099-01-01 20:00:00', -1, 10.50);


