/*
    Exercice 181 - Employees Earning More Than Their Managers
Objectif :
    Trouver les employés dont le salaire est supérieur à celui de leur manager.
Stratégie :
    1. Faire une auto-jointure (self join) sur la table Employee
    2. Associer chaque employé à son manager via managerId = id
    3. Comparer les salaires
*/
SELECT
    E.name AS Employee
FROM lc181.[Employee] AS E
INNER JOIN lc181.[Employee] AS M
    ON E.managerId = M.id      -- relie l'employé à son manager
WHERE
    E.salary > M.salary;       -- garde uniquement les employés mieux payés que leur manager
GO

/*
    Exercice 181 - Employees Earning More Than Their Managers
    Version avec CTE
    - Construire d'abord un jeu de données intermédiaire avec la CTE
    - Y stocker pour chaque employé :
        * son nom
        * son salaire
        * le nom de son manager
        * le salaire de son manager
    - Filtrer ensuite les lignes où l'employé gagne plus
*/

WITH EmployeeManagerCTE AS
(
    SELECT
        E.name AS EmployeeName,      -- nom de l'employé
        E.salary AS EmployeeSalary,  -- salaire de l'employé
        M.name AS ManagerName,       -- nom du manager
        M.salary AS ManagerSalary    -- salaire du manager
    FROM lc181.[Employee] AS E
    INNER JOIN lc181.[Employee] AS M
        ON E.managerId = M.id        -- relie chaque employé à son manager
)
SELECT
    EmployeeName AS Employee
FROM EmployeeManagerCTE
WHERE EmployeeSalary > ManagerSalary; -- garde les employés mieux payés que leur manager
GO
