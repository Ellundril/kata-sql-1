-- Exercice 1
SELECT titre, annee
FROM Film
WHERE genre = 'Western'
ORDER BY annee;

-- Exercic e2
SELECT nomAvion, capacite
FROM Avion
WHERE capacite >= 250
ORDER BY capacite DESC;