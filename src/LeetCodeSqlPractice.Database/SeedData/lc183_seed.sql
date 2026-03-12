/*
   Seed data pour l'exercice LeetCode 183
   183 - Customers Who Never Order
 */

IF NOT EXISTS (SELECT 1 FROM lc183.[Customers])
BEGIN
    INSERT INTO lc183.[Customers] (id, [name])
	VALUES
	(1, N'Joe'),
	(2, N'Henry'),
	(3, N'Sam'),
	(4, N'Max');
END
GO

IF NOT EXISTS (SELECT 1 FROM lc183.[Orders])
BEGIN
    INSERT INTO lc183.[Orders] (id, customerId)
	VALUES
	(1, 3),
	(2, 1);
END
GO
