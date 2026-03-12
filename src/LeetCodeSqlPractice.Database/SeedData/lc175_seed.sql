/*
    Seed data pour l'exercice LeetCode 175
    Combine Two Tables
*/

IF NOT EXISTS (SELECT 1 FROM lc175.Person)
BEGIN
    INSERT INTO lc175.Person (personId, firstName, lastName)
    VALUES
    (1, N'Allen', N'Wang'),
    (2, N'Bob',   N'Alice');
END
GO

IF NOT EXISTS (SELECT 1 FROM lc175.[Address])
BEGIN
    INSERT INTO lc175.[Address] (addressId, personId, city, state)
    VALUES
    (1, 2, N'New York City', N'New York'),
    (2, 3, N'Leetcode',      N'California');
END
GO
