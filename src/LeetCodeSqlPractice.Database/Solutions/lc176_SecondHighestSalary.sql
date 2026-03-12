/* 
    LeetCode 176 - Second Highest Salary
    Objectif : récupérer le deuxième salaire distinct le plus élevé.
Étapes :
    1. Sélectionner les salaires distincts.
    2. Les trier par ordre décroissant.
    3. Ignorer le premier salaire (le plus élevé).
    4. Récupérer le suivant.
*/
SELECT
    (
        SELECT DISTINCT salary
        FROM lc176.[Employee]
        ORDER BY salary DESC
        OFFSET 1 ROWS FETCH NEXT 1 ROWS ONLY
    ) AS SecondHighestSalary;

/*
    Méthode alternative utilisant MAX et une sous-requête
*/
SELECT 
    MAX(salary) AS SecondHighestSalary
FROM lc176.[Employee]
WHERE salary < (
        SELECT MAX(salary)
        FROM lc176.[Employee]
);
