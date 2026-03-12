/*
    Exercice 182 - Duplicate Emails
Objectif :
    Trouver les emails présents plusieurs fois dans la table Person.
Stratégie :
    1. Regrouper les lignes par email avec GROUP BY
    2. Compter le nombre d'occurrences de chaque email
    3. Filtrer les emails apparaissant plus d'une fois avec HAVING
*/
SELECT
    P.email AS Email
FROM lc182.[Person] AS P
GROUP BY
    P.email
HAVING
    COUNT(*) > 1;   -- on conserve uniquement les emails présents plusieurs fois
