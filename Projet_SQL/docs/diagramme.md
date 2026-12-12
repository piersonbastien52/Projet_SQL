# Diagramme

<!-- Diagramme entité-relation en Mermaid (rendu par GitHub). -->

## Diagramme entité-relation

```mermaid
erDiagram
    genre ||--o{ film : "classe"
    cinema ||--|{ salle : "possède"
    salle ||--o{ seance : "accueille"
    film ||--o{ seance : "est projeté dans"

    genre {
        int id_genre PK
        varchar nom UK "NOT NULL, unique"
    }

    cinema {
        int id_cinema PK
        varchar nom UK "NOT NULL, unique"
        varchar adresse UK "NOT NULL, unique"
    }

    salle {
        int id_salle PK
        int id_cinema FK "NOT NULL"
        varchar nom "NOT NULL, UNIQUE(id_cinema, nom)"
        int capacite "NOT NULL, > 0"
    }

    film {
        int id_film PK
        varchar titre UK "NOT NULL, unique"
        int id_genre FK "NOT NULL"
        int duree_min "NOT NULL, > 0"
        int annee_de_sortie "NOT NULL, >= 1888"
        char code_CCD UK "NOT NULL, unique, CHAR(6)"
    }

    seance {
        int id_seance PK
        int id_salle FK "NOT NULL"
        int id_film FK "NOT NULL"
        timestamp debut "NOT NULL, UNIQUE(id_salle, debut)"
        int places_vendues "NOT NULL, >= 0, <= capacite"
        decimal prix "NULL autorisé, sinon >= 0"
    }
```

## Cardinalités

<!-- Lisez chaque relation dans les deux sens, en français. -->

Un cinéma possède une ou plusieurs salles ; une salle appartient à un seul cinéma. (cette cardinalité ne peut pas être vérifié dans ce modèle de base de données)
Une salle accueille zéro ou plusieurs séances ; une séance se déroule dans une seule salle.
Un film est projeté dans zéro ou plusieurs séances ; une séance projette un seul film.
Un genre classe zéro ou plusieurs films ; un film a un seul genre.
