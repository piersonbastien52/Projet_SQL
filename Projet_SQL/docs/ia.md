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

j'ai ajouté de nouveaux éléments dans les tables, peux tu corriger le fichier sql en conséquences ?

2. **Proposition reçue** (extrait utile) :

J'ai réécrit tests.sql en entier. Comme les tests dépendent du schéma et du seed, j'ai aussi corrigé schema.sql et mis à jour seed.sql. J'ai exécuté les trois fichiers sur PostgreSQL 16 : les 67 blocs passent (49 @refuse, 18 @accepte). J'ai aussi vérifié que chaque refus vient bien de la contrainte visée.

3. **Ce que j'ai vérifié, et comment** (petit jeu de données, contre-exemple,
   calcul à la main...) :

   j'ai verifié chaque fichier modifié par l'ia et relu toutes les propositions qu'elle m'a faite

4. **Ce que j'ai gardé, corrigé ou rejeté, et pourquoi** :

j'ai gardé les test généraux (ce que je lui ais demandé). En revanche toutes les requêtes que je ne comprenais pas je les ais retiré, j'ai retiré les trigger qu'elle à implémenté et qu'on a pas vu en cours.

5. **Ce que j'aurais dû préciser dans le prompt** :

Résultat cohérent avec mes attentes, le context est bon, je n'ai donc pas d'ajout à faire (selon moi)

========================================================================================================================

1. **Prompt utilisé** (copié tel quel) :

je vais faire un fichier seed.sql, le but étant de pieger les fausses requetes dans lequel je voudrais 5 cinéma, 20 films, 5 genres. un cinéma et un film sans séance dans la semaine. Des séances à prix inconnus, complète, le dimanche 17 après 20h, avant la semaine, après, un film projetté dans au moins 3 cinémas et deux séances ex aequo au taux de remplissage le plus bas

2. **Proposition reçue** (extrait utile) :

""seed.sql""
Le fichier seed.sql est prêt. Il contient 5 cinémas, 11 salles, 5 genres, 20 films et 35 séances, sans identifiant en dur. Les INSERT de tests.sql qui laissent la base générer les identifiants ne risquent donc pas d'entrer en conflit.
Ce que le seed contient, point par point

Cinéma sans séance dans la semaine : le Cap Vert. Il a quand même une séance le dimanche 10 janvier et deux séances après la semaine, dont une à lundi 18 janvier à 00:00:00 pile. Un filtre de dates oublié ou un BETWEEN sans heures se fait donc piéger.
Film sans séance dans la semaine : « Le Phare Oublié », qui a des séances avant et après.
Prix inconnus : 6 séances à NULL, dont 2 complètes.
Séances complètes : 4.
Dimanche 17 : 3 séances après 20h (20:30, 21:15 et 23:30), plus une séance pile à 20:00:00 pour tester « après 20h » au sens strict ou large, et 2 séances plus tôt dans la journée.
Avant la semaine : 4 séances. Après : 3 séances. Une séance à lundi 11 janvier 00:00:00 pile appartient à la semaine.
Film projeté dans au moins 3 cinémas : « Le Dernier Horizon », dans 4 cinémas. C'est le seul film dans ce cas.
Ex aequo au taux de remplissage le plus bas : deux séances à 20 %, le mercredi 13 janvier : 40/200 à l'Eldorado et 10/50 au Devosge. Les capacités diffèrent, donc un tri sur les places vendues donne un autre résultat. Une division entière donne 0 presque partout. Toutes les autres séances sont à 40 % ou plus.
Noms de salle répétés : « Salle 1 » et « Salle 2 » existent dans plusieurs cinémas, ce qui piège les jointures sans le cinéma.

3. **Ce que j'ai vérifié, et comment** (petit jeu de données, contre-exemple,
   calcul à la main...) :

j'ai verifier les données implémenté dans le fichier et leur cohérence vis à vis du schéma et sa bonne exécution

4. **Ce que j'ai gardé, corrigé ou rejeté, et pourquoi** :

j'ai gardé lê fichier entier et fusionné dans le projet.

5. **Ce que j'aurais dû préciser dans le prompt** :

Résultat cohérent avec mes attentes, le context est bon, je n'ai donc pas d'ajout à faire (selon moi)

========================================================================================================================

1. **Prompt utilisé** (copié tel quel) :

à partir des exigences listé dans le fichier README et le fichier txt, analyse chaque fichier et fait moi une liste des erreurs, manques, incohérences dans ce projet

2. **Proposition reçue** (extrait utile) :

2.1 Erreurs de syntaxe bloquantes
Le fichier ne peut pas s’exécuter à cause de trois erreurs :

Ligne 28 : virgule en trop dans genre.
nom VARCHAR(100) NOT NULL UNIQUE,
);
Correction :

nom VARCHAR(100) NOT NULL UNIQUE
);
Ligne 33 : virgule manquante après UNIQUE dans cinema.
nom VARCHAR(100) NOT NULL UNIQUE
adresse VARCHAR(200) NOT NULL UNIQUE
Correction :

nom VARCHAR(100) NOT NULL UNIQUE,
adresse VARCHAR(200) NOT NULL UNIQUE
Ligne 51 : virgule manquante après le CHECK de annee_de_sortie.
annee_de_sortie INTEGER NOT NULL CHECK (annee_de_sortie >= 1888) -- commentaire
code_CCD CHAR(7) NOT NULL UNIQUE
Correction :

annee_de_sortie INTEGER NOT NULL CHECK (annee_de_sortie >= 1888),
code_CCD CHAR(7) NOT NULL UNIQUE

2.6 Historique
Le README ne demande pas explicitement une table historique séparée : il demande de conserver les séances passées et futures, ce que fait déjà seance.

En revanche :

docs/description.md décrit une section Historique avec des règles ;
docs/diagramme.md ne contient plus d’historique après votre modification ;
schema.sql ne crée pas de table historique.

3. **Ce que j'ai vérifié, et comment** (petit jeu de données, contre-exemple, calcul à la main...) :

J'ai vérifié le placement de mes virgules soit disant une erreur, sauf que si je les retire, le projet ne fonctionne plus. En executant le fichier .verif, j'obtient 0/4 car le fichier schéma ne fonctionne pas à cause des virgules manquantes que me demande l'ia de retirer.

Il est mentionné dans le projet de mettre un historique. sauf que mettre un historique , pour y trocker deux id, n'a aucun intéret. donc propolsition refuse car je ne souhaite pas pus compliquer le schéma.

4. **Ce que j'ai gardé, corrigé ou rejeté, et pourquoi** :

je n'ai rien fgardé des remarques cité plus haut. en ravanche d'autres résulats d'analyses se sont révélé interessant

5. **Ce que j'aurais dû préciser dans le prompt** :

j'aurais peut être pu demander l'execution de chaque fichier et qu'elle réalise des tests sur chacun d'entre eux pour verifier le fonctionnement correct de la base de donnée.

========================================================================================================================

1. **Prompt utilisé** (copié tel quel) :

j'ai des erreurs lors de l'execution de tests.sql, certains tests dépendent des autres et je ne le souhaite pas, est ce que tu peux corriger les tests interdépendants et corriger ceux qui génère des erreurs, si il te manque des fichiers ou des informations demande moi

2. **Proposition reçue** (extrait utile) :

J'ai réécrit tests.sql : chaque bloc est maintenant autonome. Je n'ai pas pu l'exécuter, donc il n'est pas testé.

Ce qui causait les dépendances et les erreurs

Les anciens tests s'appuyaient sur seed.sql (ORDER BY id_cinema LIMIT 1, SELECT nom FROM genre, etc.). Si le seed est vide ou différent, un INSERT ... SELECT ne touche aucune ligne : il est « accepté » sans erreur, et les tests @refuse échouent.
Certains tests @refuse étaient refusés pour la mauvaise raison. Par exemple, « même adresse » insérait un nom identique pour chaque cinéma existant, donc c'était le nom qui violait la contrainte.
Chaque bloc crée maintenant ses propres lignes (Cinéma fixture, Salle fixture, Genre fixture, Film fixture, code FIX001) et ne dépend plus ni du seed ni des autres blocs. Dans chaque test @refuse, la seule violation est celle qui est visée.
J'ai aussi ajouté un test @refuse pour deux séances au même (salle, début), qui n'existait pas.

3. **Ce que j'ai vérifié, et comment** (petit jeu de données, contre-exemple, calcul à la main...) :

j'ai verifier les tests, rééexécuté la routine de test afin de voir si les corrections étaient éfficaces

4. **Ce que j'ai gardé, corrigé ou rejeté, et pourquoi** :

j'ai gardé et testé me fichier en vu de teste.

5. **Ce que j'aurais dû préciser dans le prompt** :

Résultat cohérent avec mes attentes, le context est bon, je n'ai donc pas d'ajout à faire (selon moi)
