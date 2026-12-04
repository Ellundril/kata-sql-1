-- Exercice 1
SELECT titre, annee
FROM Film
WHERE genre = 'Western'
ORDER BY annee;

-- Exercice 2
SELECT nomAvion, capacite
FROM Avion
WHERE capacite >= 250
ORDER BY capacite DESC;

-- Exercice 3
SELECT DISTINCT villeAr
FROM Vol
ORDER BY villeAr;

-- Exercice 4
SELECT nom, prenom
FROM Artiste
WHERE annee_naissance IS NULL
ORDER BY nom;

-- Exercice 5
SELECT count(titre) AS nb_films, MIN(annee) AS premier, MAX(annee) AS dernier
FROM Film
WHERE genre = 'Science-fiction';

-- Exercice 6
SELECT villeAr, count(numVol) AS nb_vols
FROM Vol
GROUP BY villeAr
ORDER BY nb_vols DESC, villeAr;

-- Exercice 7
SELECT genre, count(titre) AS nb_films
FROM Film
GROUP BY genre
HAVING nb_films >=3
ORDER BY nb_films DESC, genre;

-- Exercice 8
SELECT genre, count(titre) AS nb_films
FROM Film
WHERE annee >= 1990
GROUP BY genre
HAVING nb_films >=3
ORDER BY nb_films DESC, genre;

-- Exercice 9
SELECT v.villeDep, p.nomPil, a.nomAvion
FROM Vol v
JOIN Pilote p ON v.numPil = p.numPil
JOIN Avion a ON a.numAvion = v.numAvion
WHERE v.villeAr = 'Paris'
ORDER BY villeDep DESC;

-- Exercice 10
SELECT a.nom, a.prenom, count(f.titre) AS nb_films
FROM Artiste a
JOIN Film f ON a.id = f.id_realisateur
WHERE f.annee BETWEEN 1990 AND 2000
GROUP BY a.nom 
HAVING nb_films >=2
ORDER BY nb_films DESC, a.nom;

--Exercice 11
SELECT a.nom, a.prenom, count(f.titre) AS nb_films
FROM Artiste a
LEFT JOIN Film f ON a.id = f.id_realisateur
WHERE a.annee_naissance = 1943
GROUP BY a.nom 
ORDER BY nb_films DESC, a.nom;

-- Exercice 12
SELECT a.nomAvion, count(v.numvol) AS nb_vols
FROM Avion a
LEFT JOIN Vol v ON a.numAvion = v.numAvion
WHERE a.numAvion <= 4
GROUP BY a.nomAvion
ORDER BY a.nomAvion;

-- Exercice 13 
SELECT a.nomAvion, a.loc, count(v.numvol) AS nb_vols
FROM Avion a
LEFT JOIN Vol v ON a.numAvion = v.numAvion
WHERE a.capacite < 250
GROUP BY a.nomAvion
ORDER BY nb_vols;

-- Exercice 14
SELECT p.nomPil, count(v.numVol) AS nb_longs_vols, SUM(v.heureAr-v.heureDep) AS heures 
FROM Pilote p
JOIN Vol v ON v.numPil = p.numPil
WHERE v.heureAr-v.heureDep >=3
GROUP BY p.nomPil
ORDER BY nb_longs_vols DESC, p.nomPil;

-- Questions de recul
-- 1. Je n'ai filtré 2 fois que dans le 8 mais je me suis peut-être trompée. Dans WHERE je filtre la colonne année alors que dans HAVING je filtre sur une agrégation (le nb de films)
-- 2. Dans l'exercice 11 si je fais la même requête sans LEFT devant JOIN je n'obtiens que Jean-Jacques Annaud puisque les autres artistes n'ont pas de correspondance avec la table des films
-- 3. Le nombre de vols du concorde passe à 1 car le count(*) (all) compte toutes les lignes même si le concorde n'a pas de vol.  