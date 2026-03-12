/* Jeu de test local pour l'exercice 177 */
-- Vérification du contenu

SELECT *
FROM [lc177].[Employee];

-- Test de la fonction
SELECT [lc177].getNthHighestSalary(2);
SELECT [lc177].getNthHighestSalary(1);
SELECT [lc177].getNthHighestSalary(5);
