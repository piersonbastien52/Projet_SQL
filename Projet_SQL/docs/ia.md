# Une proposition d'IA, vérifiée

1. **Prompt utilisé** (copié tel quel) :

peux-tu me lister les erreurs du fichier tests.sql

2. **Proposition reçue** (extrait utile) :

```
Marqueurs mal formés

Plusieurs lignes sont écrites --@refuse ou --@accepte, sans espace. Le vérificateur attend probablement -- @refuse.
Certains blocs n'ont pas de marqueur : « (Une séance est soit à venir… ) » et « Une salle ne peut pas accueillir deux séances ».

Les tests ne testent pas ce qu'ils annoncent

Presque tous les INSERT sont incomplets. Par exemple INSERT INTO salle (nom) VALUES (NULL) échoue pour trois raisons (id_cinema, capacite, nom).
Un @refuse doit contenir une seule anomalie, avec toutes les autres colonnes valides.
Pire, les @accepte échouent tous, car des colonnes NOT NULL manquent :
film (duree_min), film (id_genre) ;
seance (prix), seance (debut), seance (places_vendues).
Il faut insérer des lignes complètes, avec des sous-requêtes sur le jeu de données ((SELECT id_salle FROM salle LIMIT 1)) plutôt que id_genre = 1 en dur
```

3. **Ce que j'ai vérifié, et comment** (petit jeu de données, contre-exemple,
   calcul à la main...) :

   j'ai pu grâce au erreurs listé, corrigé une à une les erreurs et omissions que j'ai pu faire. j'ai ainsi appris que je ne pouvais pas remplir une seule donnée spécifique dans une table sans toutes les actualiser.

4. **Ce que j'ai gardé, corrigé ou rejeté, et pourquoi** :

je n'ai pas accepté le code qu'il a générer pour corriger mes erreurs car je n'aurais rien appris

5. **Ce que j'aurais dû préciser dans le prompt** :

je ne souhaitrais pas de correction mais simplement une liste des choses à corriger, afin d'éviter qu'il ne fasse les deux

==========================================================================================

1. **Prompt utilisé** (copié tel quel) :

Cette routine de test te semble t'elle correcte ? y a t'il des incohérences ou erreurs dedans ?

2. **Proposition reçue** (extrait utile) :

NSERT INTO cinema (nom) VALUES (NULL); ✅ Correct. Le refus s'effectue bien car nom est NOT NULL.
INSERT INTO cinema (nom) SELECT nom FROM cinema; ⚠️ Attention au contexte.
Si la table est vide, cette instruction n'insère aucune ligne (0 lignes affectées) et ne provoque pas d'erreur. Cela peut sembler "réussi" à tort.
Si la table contient déjà des lignes, elle tente de copier le premier nom. Si ce nom existe déjà, la contrainte UNIQUE provoque l'erreur souhaitée. C'est un test correct uniquement si la table n'est pas vide.

3. **Ce que j'ai vérifié, et comment** (petit jeu de données, contre-exemple,
   calcul à la main...) :

J'ai corrigé le soucis afin d'eviter une potentielle erreur, étant donné que je ne peux pas encore executer le fichier test.

4. **Ce que j'ai gardé, corrigé ou rejeté, et pourquoi** :

J'ai modifié mon SELECT nom FROM cinema pour le remplacer par :

INSERT INTO cinema (nom) VALUES ('Cinéma de test');
INSERT INTO cinema (nom) VALUES ('Cinéma de test');

5. **Ce que j'aurais dû préciser dans le prompt** :

j'aurais pu lui demandé d'éxecuter le code savoir si il à détecté des erreurs lors de l'execution.

===========================================================================================

1. **Prompt utilisé** (copié tel quel) :

2. **Proposition reçue** (extrait utile) :

3. **Ce que j'ai vérifié, et comment** (petit jeu de données, contre-exemple,
   calcul à la main...) :

4. **Ce que j'ai gardé, corrigé ou rejeté, et pourquoi** :

5. **Ce que j'aurais dû préciser dans le prompt** :
