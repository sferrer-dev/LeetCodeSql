/*
    LeetCode 175
    Combine Two Tables
Objectif :
    Récupérer le prénom, le nom, la ville et l'état
    pour chaque personne.
La jointure LEFT JOIN permet de conserver toutes
    les personnes même si aucune adresse n'existe.
*/
SELECT 
    P.[firstName],
    P.[lastName],
    A.[city],
    A.[state]
FROM [lc175].[Person] AS P
LEFT JOIN [lc175].[Address] AS A
       ON P.[personId] = A.[personId];
