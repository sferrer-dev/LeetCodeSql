/*
   Seed data pour l'exercice LeetCode 181
   181 - Employees Earning More Than Their Managers
*/

IF NOT EXISTS (SELECT 1 FROM lc181.[Employee])
BEGIN
    INSERT INTO lc181.[Employee] (id, name, salary, managerId)
    VALUES
    (1, N'Joe',   70000, 3),
    (2, N'Henry', 80000, 4),
    (3, N'Sam',   60000, NULL),
    (4, N'Max',   90000, NULL);
    END
GO
