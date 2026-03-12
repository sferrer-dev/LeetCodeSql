/*
    Seed data pour l'exercice LeetCode 176
    Second Highest Salary
*/

IF NOT EXISTS (SELECT 1 FROM lc176.[Employee])
BEGIN
    INSERT INTO lc176.[Employee] (id, salary)
    VALUES
    (1, 100),
    (2, 200),
    (3, 300);
END
GO