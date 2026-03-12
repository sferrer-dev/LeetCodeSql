/*
   Seed data pour l'exercice LeetCode 182
   182 - Duplicate Emails
 */

IF NOT EXISTS (SELECT 1 FROM lc182.[Person])
BEGIN
    INSERT INTO lc182.Person (id, email)
    VALUES
    (1, N'a@b.com'),
    (2, N'c@d.com'),
    (3, N'a@b.com');
END
GO
