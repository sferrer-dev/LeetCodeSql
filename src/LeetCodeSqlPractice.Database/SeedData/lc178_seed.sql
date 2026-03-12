/*
    Seed data pour l'exercice LeetCode 178
    178 - Rank Scores
*/

IF NOT EXISTS (SELECT 1 FROM lc178.[Scores])
BEGIN
    INSERT INTO lc178.[Scores] (id, score)
    VALUES
    (1, 3.50),
    (2, 3.65),
    (3, 4.00),
    (4, 3.85),
    (5, 4.00),
    (6, 3.65);
END
GO
