/*
    Seed data pour l'exercice LeetCode 177
    Nth Highest Salary
*/

IF NOT EXISTS (SELECT 1 FROM lc177.[Employee])
BEGIN
    INSERT INTO lc177.[Employee] (id, salary)
    VALUES
    (1, 100),
    (2, 200),
    (3, 300),
    (4, 300),
    (5, 150);
END
GO
