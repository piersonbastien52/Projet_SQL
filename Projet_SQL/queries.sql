-- =====================================================================
-- Cinémas de Dijon - requêtes
-- Une seule requête SELECT après chaque marqueur « -- Qn ». Ne changez
-- ni les marqueurs ni les noms de colonnes demandés.
-- Semaine de référence : du lundi 11 au dimanche 17 janvier 2027.
-- =====================================================================

-- Q1 Séances de la semaine et prix moyen, pour chaque cinéma (cinema, nb_seances, prix_moyen)

SELECT c.nom AS cinema, COUNT(*) AS nb_seances, AVG(se.prix) AS prix_moyen
FROM cinema c
JOIN salle s ON c.id_cinema = s.id_cinema
JOIN seance se ON s.id_salle = se.id_salle
WHERE se.debut >= '2027-01-11' AND se.debut < '2027-01-18'
GROUP BY c.nom
ORDER BY c.nom;

-- Q2 Séance la moins remplie, ex æquo compris (cinema, salle, film, debut, taux_remplissage)

SELECT c.nom AS cinema, s.nom AS salle, f.titre AS film, se.debut, (se.places_vendues::decimal / s.capacite) AS taux_remplissage
FROM seance se
JOIN salle s ON se.id_salle = s.id_salle
JOIN cinema c ON s.id_cinema = c.id_cinema
JOIN film f ON se.id_film = f.id_film
ORDER BY taux_remplissage ASC;
FETCH FIRST 1 ROWS WITH TIES;

-- Q3 Films projetés dans au moins 3 cinémas (film, nb_cinemas)

SELECT f.titre AS film, COUNT(DISTINCT c.id_cinema) AS nb_cinemas
FROM film f
JOIN seance se ON f.id_film = se.id_film
JOIN salle s ON se.id_salle = s.id_salle
JOIN cinema c ON s.id_cinema = c.id_cinema
GROUP BY f.titre
HAVING COUNT(DISTINCT c.id_cinema) >= 3
ORDER BY f.titre;

-- Q4 Films sans aucune séance de la semaine à moins de 7 € (film)

SELECT f.titre AS film
FROM film f
WHERE NOT EXISTS (
    SELECT 1
    FROM seance se
    JOIN salle s ON se.id_salle = s.id_salle
    JOIN cinema c ON s.id_cinema = c.id_cinema
    WHERE se.id_film = f.id_film
    AND se.prix < 7
    AND se.debut >= '2027-01-11' AND se.debut < '2027-01-18'
    )
ORDER BY f.titre;

-- Q5 Top 3 des films par places vendues, ex æquo compris (film, places_vendues)

SELECT f.titre AS film, SUM(se.places_vendues) AS places_vendues
FROM film f
JOIN seance se ON f.id_film = se.id_film
GROUP BY f.titre
ORDER BY places_vendues DESC
FETCH FIRST 3 ROWS WITH TIES;   