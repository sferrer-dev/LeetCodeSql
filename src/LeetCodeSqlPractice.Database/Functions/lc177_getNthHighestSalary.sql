/*
    Exercice 177 - Nth Highest Salary

    Objectif :
    Retourner le N-ième salaire distinct le plus élevé dans la table Employee.

    Principe de la solution :
    1. Supprimer les doublons de salaire avec DISTINCT
    2. Trier les salaires du plus grand au plus petit
    3. Attribuer un rang à chaque salaire avec ROW_NUMBER()
    4. Sélectionner le salaire correspondant au rang N
*/

CREATE FUNCTION [lc177].[getNthHighestSalary] (@N INT)
RETURNS INT
AS
BEGIN
    -- Variable qui contiendra le salaire retourné par la fonction
    DECLARE @Result INT;

    SELECT @Result = X.salary
    FROM
    (
        SELECT
            salary,

            -- ROW_NUMBER() attribue un numéro de ligne
            -- ici les salaires sont triés du plus grand au plus petit
            -- le salaire le plus élevé aura rn = 1
            -- le second rn = 2, etc.
            ROW_NUMBER() OVER (ORDER BY salary DESC) AS rn

        FROM
        (
            -- DISTINCT permet de supprimer les salaires dupliqués
            -- car l'exercice demande le N-ième salaire DISTINCT
            SELECT DISTINCT salary
            FROM [lc177].[Employee]

        ) AS D -- Table dérivée contenant uniquement les salaires uniques

    ) AS X -- Table dérivée contenant les salaires + leur rang

    -- On filtre pour récupérer uniquement le rang demandé
    WHERE X.rn = @N;

    -- Si aucun salaire n'existe pour ce rang,
    -- la variable @Result restera NULL (comportement attendu par LeetCode)
    RETURN @Result;

END;