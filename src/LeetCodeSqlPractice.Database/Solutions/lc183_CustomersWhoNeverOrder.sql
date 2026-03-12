/*
    Exercice 183 - Customers Who Never Order
Objectif :
    Retourner le nom des clients qui n'ont passé aucune commande.
Stratégie :
    1. Prendre tous les clients depuis la table Customers
    2. Faire une jointure externe gauche (LEFT JOIN) vers Orders
    3. Repérer les clients sans correspondance dans Orders
       => O.id IS NULL
*/
SELECT
    C.[name] AS Customers
FROM lc183.[Customers] AS C
LEFT JOIN lc183.[Orders] AS O
    ON O.customerId = C.id
WHERE O.id IS NULL;

/*
    Variante avec NOT EXISTS
Idée :
    Retourner les clients pour lesquels
    aucune commande n'existe dans Orders.
*/
SELECT
    C.[name] AS Customers
FROM lc183.[Customers] AS C
WHERE NOT EXISTS
(
    SELECT 1
    FROM lc183.[Orders] AS O
    WHERE O.customerId = C.id
);
