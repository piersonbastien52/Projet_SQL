# Description fonctionnelle

## Ce que la base doit permettre

Cette base regroupe les cinémas de Dijon, leurs salles, les films et leurs séances.
Elle permet de retrouver les séances d'une semaine, leurs prix, le taux de remplissage et les films projetés.

## Entités et règles métier

### Cinéma

- Un cinéma a forcément un nom.
- Le nom d’un cinéma est unique (deux cinémas ne peuvent pas porter le même nom).
- Un cinéma peut ne pas avoir de séance programmée.
- Un cinema a une adresse unique.

### Salle

- Une salle a forcément un nom.
- Une salle a forcément une capacité.
- La capacité d’une salle doit être strictement supérieure à 0.
- Une salle appartient à un seul et unique cinéma.
- Le nom d’une salle est unique au sein de son cinéma, deux salles d’un même cinéma ne peuvent pas avoir le même nom

### Genre

- Un genre a forcément un nom.
- Le nom d’un genre est unique.
- Un genre n’est pas un film : plusieurs films peuvent partager le même genre.

### Film

- Un film a forcément un titre unique.
- Un film a forcément une durée (en minute).
- La durée d’un film doit être supérieure à 0.
- Un film a forcément un seul genre.
- chaque film porte un code CCD
- un film a forcément une date de sortie
- un film à focément un code CCD UNIQUE

### Séance

- Une séance projette forcément un film.
- Une séance débute forcément à une date et une heure.
- Une séance se déroule forcément dans une salle.
- Une séance a un prix plein ; il est connu ou à confirmer (NULL).
- Si le prix est renseigné, il ne peut pas être négatif.
- Une séance à prix inconnu reste programmée.
- Une séance a un nombre de places vendues : minimum 0
- Une séance à un prix même NULL
- Une séance ne peut pas avoir moins de 0 place vendu

### Historique

- Toute séance doit être référencée dans l’Historique.
- Une séance n’apparaît qu’une seule fois dans l’Historique.

## Hypothèses

// la plupart des hypothèses posées on pu être testé dans le fichier tests.sql, elles n'ont donc plus leur place dans hypothèses mais en règles métiers

## Limites connues

- une séance à un prix unique
- places vendues supérieur au maximum égal à la capacité de la salle concernée.
- Pas deux séances en même temps dans la même salle
- Un cinéma possède une ou plusieurs salles.
