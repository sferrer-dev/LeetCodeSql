/*
    Script Post-Deployment
    Projet : LeetCodeSqlPractice.Database

    Objectif :
    Charger les données de test nécessaires aux exercices LeetCode
    après le déploiement du schéma de la base.
*/

PRINT 'Loading seed data for LeetCode exercises...';
GO

-- Exercice 175
:r ..\SeedData\lc175_seed.sql

-- Exercice 176
:r ..\SeedData\lc176_seed.sql

-- Exercice 177
:r ..\SeedData\lc177_seed.sql

-- Exercice 178
:r ..\SeedData\lc178_seed.sql

-- Exercice 180
:r ..\SeedData\lc180_seed.sql

-- Exercice 181
:r ..\SeedData\lc181_seed.sql

-- Exercice 182
:r ..\SeedData\lc182_seed.sql

-- Exercice 183
:r ..\SeedData\lc183_seed.sql

PRINT 'Seed data loading completed.';
GO
