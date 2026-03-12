/*
    Seed data pour l'exercice LeetCode 180
    180 - Consecutive Numbers
*/

IF NOT EXISTS (SELECT 1 FROM lc180.[Logs])
BEGIN
    INSERT INTO lc180.[Logs] (id, num)
    VALUES
    (1, 1),
    (2, 1),
    (3, 1),
    (4, 2),
    (5, 1),
    (6, 2),
    (7, 2);
END
GO
