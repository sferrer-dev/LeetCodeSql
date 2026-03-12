/*
    Exercice 178 - Rank Scores

    Objectif :
    Attribuer un rang aux scores du plus élevé au plus faible.

    Règles :
    - Les scores identiques partagent le même rang.
    - Les rangs doivent être consécutifs (pas de trou).

    Stratégie :
    Utiliser la fonction analytique DENSE_RANK() qui :
    - classe les valeurs
    - donne le même rang aux doublons
    - garantit des rangs consécutifs
*/

SELECT
    S.score,
    -- DENSE_RANK attribue un rang sans "trou"
    DENSE_RANK() OVER (ORDER BY S.score DESC) AS [rank]
FROM [lc178].[Scores] AS S
-- Le résultat doit être trié du score le plus élevé au plus faible
ORDER BY S.score DESC;
GO

-- Solution alternative
SELECT
    S1.score,
    (
        SELECT COUNT(DISTINCT S2.score)
        FROM [lc178].[Scores] AS S2
        WHERE S2.score >= S1.score
    ) AS [rank]
FROM [lc178].[Scores] AS S1
ORDER BY S1.score DESC;
GO
