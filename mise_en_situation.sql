-- Mise en situation : écrire vos requêtes ci-dessous.
USE arena212-evaluation;

-- Partie 1 — Modifier la structure (10 min)
-- Ajouter à la table tournois une colonne capacite_max de type entier, obligatoire, strictement positive et de valeur par défaut 32
ALTER TABLE tournois ADD COLUMN capacite_max INT NOT NULL DEFAULT 32;
-- Modifier la capacité maximale d’un tournoi existant pour la fixer à 64 places.
UPDATE tournois SET capacite_max = 64 WHERE id = 1;

-- Partie 2 — Manipuler les données (10 min)
-- Ajouter un nouveau tournoi associé à un jeu existant, avec un prize pool de 8 000 DH et le statut a_venir. Choisir les autres valeurs obligatoires.
INSERT INTO tournois (id, nom, jeu_id, ville, date_tournoi, prize_pool, statut, capacite_max) VALUES (9, 'FC cup', 2, 'Casablanca', '2027-12-01', 8000.00, 'a_venir', 64);
-- Inscrire deux joueurs existants à ce nouveau tournoi.
INSERT INTO inscriptions (joueur_id, tournoi_id) VALUES (19, 9);
INSERT INTO inscriptions (joueur_id, tournoi_id) VALUES (20, 9);
-- Augmenter de 20 % le prize pool de tous les tournois à venir.
UPDATE tournois SET prize_pool = prize_pool * 1.2;
-- Supprimer une des deux inscriptions ajoutées précédemment.
DELETE FROM inscriptions WHERE tournoi_id = 9;

-- Partie 3 — Interroger les données (20 min)
-- Afficher les joueurs dont le pseudo commence par A.
SELECT * FROM joueurs WHERE pseudo LIKE 'A%';
-- Afficher les tournois dont le prize pool est compris entre 3 000 et 10 000 DH inclus.
SELECT * FROM tournois WHERE prize_pool BETWEEN 3000 AND 10000;
-- Afficher les trois tournois à venir ayant les prize pools les plus élevés.
SELECT * FROM tournois ORDER BY prize_pool DESC LIMIT 3;
-- Calculer le prize pool moyen des tournois terminés.
SELECT AVG(prize_pool) AS moyen_de_prize FROM tournois WHERE statut = termine;
-- Afficher le nombre de tournois pour chaque statut.
SELECT COUNT(*) AS NOMBRE_TOURNOIS, statut FROM tournois GROUP BY statut;
-- Afficher les villes dont le total des prize pools dépasse 10 000 DH, ainsi que ce total.
SELECT ville, SUM(prize_pool) AS prize_total FROM tournois GROUP BY ville HAVING SUM(prize_pool) > 10000;

--Partie 4 — Places restantes (5 min)
--Afficher le nom de chaque tournoi, sa capacité maximale et son nombre de places restantes (capacité moins nombre d’inscriptions). Inclure les tournois sans inscription.

SELECT t.nom, t.capacite_max, t.capacite_max - COUNT(i.id) AS places_restantes FROM tournois AS t JOIN inscriptions AS i ON t.id = i.tournoi_id;
