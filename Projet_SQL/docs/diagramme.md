# Diagramme

<!-- Diagramme entité-relation en Mermaid (rendu par GitHub). -->

```mermaid
erDiagram
    CINEMA ||--|{ SALLE : "possède"
    SALLE ||--o{ SEANCE : "accueille"
    FILM ||--o{ SEANCE : "est projeté dans"
    GENRE ||--o{ FILM : "classe"
    SEANCE ||--|| HISTORIQUE : "est référencée dans"

    CINEMA {
        int id_cinema PK
        varchar nom UK "NOT NULL, unique"
    }

    SALLE {
        int id_salle PK
        int id_cinema FK "NOT NULL"
        varchar nom "NOT NULL, unique par cinéma"
        int capacite "NOT NULL, > 0"
    }

    GENRE {
        int id_genre PK
        varchar nom UK "NOT NULL, unique"
    }

    FILM {
        int id_film PK
        varchar titre UK "NOT NULL, unique"
        int id_genre FK "NOT NULL"
        int duree_min "NOT NULL, > 0"
    }

    SEANCE {
        int id_seance PK
        int id_salle FK "NOT NULL"
        int id_film FK "NOT NULL"
        timestamp debut "NOT NULL"
        int places_vendues "NOT NULL, >= 0, <= capacité de la salle"
        decimal prix "NULL si à confirmer, sinon >= 0"
    }

    HISTORIQUE {
        int id_historique PK
        int id_seance FK "NOT NULL, unique"
    }
```

## Cardinalités

<!-- Lisez chaque relation dans les deux sens, en français. -->

- Un cinéma possède une ou plusieurs salles ; une salle appartient à un seul cinéma.
- Une salle accueille zéro ou plusieurs séances ; une séance se déroule dans une seule salle.
- Un film est projeté dans zéro ou plusieurs séances ; une séance projette un seul film.
- Un genre classe zéro ou plusieurs films ; un film a un seul genre.
- Une séance apparaît une seule fois dans l'historique ; une ligne d'historique référence une seule séance.
