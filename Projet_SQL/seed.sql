-- =====================================================================
-- Cinémas de Dijon - données
-- Exécuté juste après schema.sql. Privilégiez les cas métier (voir le
-- README) plutôt que le volume.
-- =====================================================================


-- ---------------------------------------------------------------------
-- Genres (5)
-- ---------------------------------------------------------------------
INSERT INTO genre (nom) VALUES
    ('Action'),
    ('Comédie'),
    ('Drame'),
    ('Science-fiction'),
    ('Animation');


-- ---------------------------------------------------------------------
-- Cinémas (5)
-- ---------------------------------------------------------------------
INSERT INTO cinema (nom, adresse) VALUES
    ('Cinéma Eldorado', '12 rue de la Liberté, 21000 Dijon'),
    ('Cinéma Darcy',    '4 place Darcy, 21000 Dijon'),
    ('Cinéma Devosge',  '8 rue Devosge, 21000 Dijon'),
    ('Cinéma Olympia',  '25 rue Berbisey, 21000 Dijon'),
    ('Cinéma Cap Vert', '1 avenue du Cap Vert, 21800 Quetigny');


-- ---------------------------------------------------------------------
-- Salles (11)
-- ---------------------------------------------------------------------
INSERT INTO salle (id_cinema, nom, capacite)
SELECT c.id_cinema, v.salle, v.capacite
FROM (VALUES
    ('Cinéma Eldorado', 'Salle 1', 200),
    ('Cinéma Eldorado', 'Salle 2', 120),
    ('Cinéma Eldorado', 'Salle 3',  80),
    ('Cinéma Darcy',    'Salle 1', 150),
    ('Cinéma Darcy',    'Salle 2',  60),
    ('Cinéma Devosge',  'Salle A', 100),
    ('Cinéma Devosge',  'Salle B',  50),
    ('Cinéma Olympia',  'Salle 1', 180),
    ('Cinéma Olympia',  'Salle 2',  90),
    ('Cinéma Cap Vert', 'Salle 1', 250),
    ('Cinéma Cap Vert', 'Salle 2', 100)
) AS v(cinema, salle, capacite)
JOIN cinema c ON c.nom = v.cinema;


-- ---------------------------------------------------------------------
-- Films (20)
-- ---------------------------------------------------------------------
INSERT INTO film (titre, id_genre, duree_min, annee_de_sortie, code_CCD)
SELECT v.titre, g.id_genre, v.duree_min, v.annee, v.code
FROM (VALUES
    ('Le Dernier Horizon',        'Science-fiction', 130, 2025, 'CCD0001'),
    ('Nuit Blanche à Dijon',      'Comédie',          95, 2024, 'CCD0002'),
    ('Les Vignes de Bourgogne',   'Drame',           118, 2023, 'CCD0003'),
    ('Course Folle',              'Action',          105, 2025, 'CCD0004'),
    ('Le Petit Dragon',           'Animation',        85, 2024, 'CCD0005'),
    ('Étoiles Mortes',            'Science-fiction', 142, 2022, 'CCD0006'),
    ('Le Grand Quiproquo',        'Comédie',          92, 2023, 'CCD0007'),
    ('Sous la Pluie',             'Drame',           110, 2021, 'CCD0008'),
    ('Opération Valise',          'Action',          100, 2024, 'CCD0009'),
    ('Pomme et Poire',            'Animation',        78, 2025, 'CCD0010'),
    ('Orbite Zéro',               'Science-fiction', 125, 2023, 'CCD0011'),
    ('Mariage en Folie',          'Comédie',          98, 2022, 'CCD0012'),
    ('La Dernière Lettre',        'Drame',           135, 2020, 'CCD0013'),
    ('Poursuite Nocturne',        'Action',          108, 2025, 'CCD0014'),
    ('Les Aventures de Mousse',   'Animation',        82, 2023, 'CCD0015'),
    ('Le Cercle Brisé',           'Drame',           121, 2019, 'CCD0016'),
    ('Zéro Gravité',              'Science-fiction', 115, 2024, 'CCD0017'),
    ('Coup de Théâtre',           'Comédie',          90, 2022, 'CCD0018'),
    ('Mission Cobra',             'Action',          112, 2025, 'CCD0019'),
    ('Le Phare Oublié',           'Drame',           128, 2021, 'CCD0020')
) AS v(titre, genre, duree_min, annee, code)
JOIN genre g ON g.nom = v.genre;


-- ---------------------------------------------------------------------
-- Séances (35)
-- Aucune salle n'a deux séances qui se chevauchent.
-- ---------------------------------------------------------------------
INSERT INTO seance (id_salle, id_film, debut, places_vendues, prix)
SELECT s.id_salle, f.id_film, CAST(v.debut AS TIMESTAMP), v.places, CAST(v.prix AS DECIMAL(10,2))
FROM (VALUES
    -- ===== Avant la semaine =====
    ('Cinéma Cap Vert', 'Salle 2', 'Course Folle',            '2027-01-10 14:00:00',  55,  8.00),
    ('Cinéma Cap Vert', 'Salle 1', 'Le Phare Oublié',         '2027-01-10 21:00:00', 120,  9.50),
    ('Cinéma Eldorado', 'Salle 3', 'Opération Valise',        '2027-01-10 23:30:00',  40,  8.00),
    ('Cinéma Devosge',  'Salle A', 'Nuit Blanche à Dijon',    '2027-01-04 20:30:00',  70,  9.00),

    -- ===== Lundi 11 janvier =====
    ('Cinéma Darcy',    'Salle 2', 'Mariage en Folie',        '2027-01-11 00:00:00',  30,  7.00),
    ('Cinéma Devosge',  'Salle A', 'Nuit Blanche à Dijon',    '2027-01-11 18:00:00',  60,  9.00),
    ('Cinéma Eldorado', 'Salle 1', 'Le Dernier Horizon',      '2027-01-11 20:30:00', 150, 11.00),

    -- ===== Mardi 12 janvier =====
    ('Cinéma Eldorado', 'Salle 2', 'Les Vignes de Bourgogne', '2027-01-12 14:00:00',  70,  8.50),
    ('Cinéma Olympia',  'Salle 2', 'Le Petit Dragon',         '2027-01-12 14:00:00',  45,  6.50),
    ('Cinéma Darcy',    'Salle 1', 'Le Dernier Horizon',      '2027-01-12 17:00:00',  90, 10.50),
    ('Cinéma Olympia',  'Salle 1', 'Course Folle',            '2027-01-12 20:30:00', 135, 11.00),

    -- ===== Mercredi 13 janvier (les deux taux les plus bas : 20 %) =====
    ('Cinéma Eldorado', 'Salle 1', 'Étoiles Mortes',          '2027-01-13 14:00:00',  40,  9.00),
    ('Cinéma Devosge',  'Salle B', 'Le Grand Quiproquo',      '2027-01-13 17:00:00',  10,  7.50),
    ('Cinéma Olympia',  'Salle 1', 'Le Dernier Horizon',      '2027-01-13 17:00:00', 100, 10.00),
    ('Cinéma Devosge',  'Salle A', 'Sous la Pluie',           '2027-01-13 20:30:00', 100,  NULL),

    -- ===== Jeudi 14 janvier =====
    ('Cinéma Eldorado', 'Salle 3', 'Opération Valise',        '2027-01-14 14:00:00',  80,  8.00),
    ('Cinéma Darcy',    'Salle 2', 'Pomme et Poire',          '2027-01-14 14:00:00',  35,  6.00),
    ('Cinéma Devosge',  'Salle A', 'Le Dernier Horizon',      '2027-01-14 17:00:00',  55,  9.50),
    ('Cinéma Eldorado', 'Salle 2', 'Orbite Zéro',             '2027-01-14 20:30:00',  84,  NULL),

    -- ===== Vendredi 15 janvier =====
    ('Cinéma Eldorado', 'Salle 3', 'Les Aventures de Mousse', '2027-01-15 17:00:00',  50,  6.50),
    ('Cinéma Olympia',  'Salle 2', 'La Dernière Lettre',      '2027-01-15 20:30:00',  60,  9.50),
    ('Cinéma Darcy',    'Salle 1', 'Poursuite Nocturne',      '2027-01-15 20:30:00', 120, 10.50),
    ('Cinéma Devosge',  'Salle B', 'Le Cercle Brisé',         '2027-01-15 20:30:00',  30,  NULL),

    -- ===== Samedi 16 janvier =====
    ('Cinéma Darcy',    'Salle 1', 'Mission Cobra',           '2027-01-16 14:00:00',  70,  8.00),
    ('Cinéma Olympia',  'Salle 1', 'Coup de Théâtre',         '2027-01-16 17:00:00',  90,  8.50),
    ('Cinéma Eldorado', 'Salle 1', 'Zéro Gravité',            '2027-01-16 20:30:00', 200, 12.00),

    -- ===== Dimanche 17 janvier =====
    ('Cinéma Eldorado', 'Salle 2', 'Les Vignes de Bourgogne', '2027-01-17 14:00:00',  50,  8.50),
    ('Cinéma Darcy',    'Salle 2', 'Pomme et Poire',          '2027-01-17 17:00:00',  30,  6.00),
    ('Cinéma Darcy',    'Salle 1', 'Poursuite Nocturne',      '2027-01-17 20:00:00', 100, 10.50),
    ('Cinéma Eldorado', 'Salle 1', 'Le Dernier Horizon',      '2027-01-17 20:30:00', 160, 11.00),
    ('Cinéma Olympia',  'Salle 1', 'Course Folle',            '2027-01-17 21:15:00', 180,  NULL),
    ('Cinéma Devosge',  'Salle A', 'Nuit Blanche à Dijon',    '2027-01-17 23:30:00',  45,  NULL),

    -- ===== Après la semaine =====
    ('Cinéma Cap Vert', 'Salle 1', 'Zéro Gravité',            '2027-01-18 00:00:00', 100,  NULL),
    ('Cinéma Eldorado', 'Salle 1', 'Le Dernier Horizon',      '2027-01-18 20:30:00', 120, 11.00),
    ('Cinéma Cap Vert', 'Salle 2', 'Le Phare Oublié',         '2027-01-19 20:30:00',  75,  9.50)
) AS v(cinema, salle, film, debut, places, prix)
JOIN cinema c ON c.nom = v.cinema
JOIN salle  s ON s.id_cinema = c.id_cinema AND s.nom = v.salle
JOIN film   f ON f.titre = v.film;