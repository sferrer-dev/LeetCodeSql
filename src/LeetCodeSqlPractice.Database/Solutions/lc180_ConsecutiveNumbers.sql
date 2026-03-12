/*
    Exercice 180 - Consecutive Numbers

    Objectif :
    Trouver les nombres apparaissant au moins trois fois
    consécutivement dans la table Logs.

    Stratégie :
    Utiliser les fonctions analytiques LAG et LEAD pour comparer
    la valeur actuelle avec la ligne précédente et la ligne suivante.
*/

SELECT DISTINCT
    L.num AS ConsecutiveNums
FROM
(
    SELECT
        id,
        num,

        -- valeur de la ligne précédente
        LAG(num, 1) OVER (ORDER BY id) AS prev_num,

        -- valeur de la ligne suivante
        LEAD(num, 1) OVER (ORDER BY id) AS next_num

    FROM [lc180].[Logs]
) AS L
WHERE
    -- si la valeur précédente et suivante sont identiques
    -- alors il existe au moins 3 valeurs consécutives
    L.num = L.prev_num
    AND L.num = L.next_num;
GO

/*
    Solution basée sur des auto-jointures

    Principe :
    comparer une ligne avec les deux suivantes.
*/

SELECT DISTINCT
    L1.num AS ConsecutiveNums
FROM [lc180].[Logs] L1
INNER JOIN [lc180].[Logs] L2
    ON L2.id = L1.id + 1
INNER JOIN [lc180].[Logs] L3
    ON L3.id = L1.id + 2
WHERE
    L1.num = L2.num
    AND L2.num = L3.num;
GO
