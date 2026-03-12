# LeetCodeSql
![T-SQL](https://img.shields.io/badge/Language-T--SQL-blue)
![SSDT](https://img.shields.io/badge/Project-SSDT-purple)
![SQL Server](https://img.shields.io/badge/SQL%20Server-2019-red)

Projet SQL centré sur la résolution d'exercices **LeetCode SQL** avec **SQL Server 2019 Developer Edition** et **SSDT (SQL Server Data Tools)**.

## 🎯 Objectif du projet

Le projet vise à créer un environnement local structuré pour pratiquer, documenter et organiser des solutions SQL issues de ma liste de favoris LeetCode data / SQL. 

Ce projet illustre notamment :
* la modélisation et l'organisation d'un projet de base de données ;
* l'écriture de solutions SQL robustes, lisibles, maintenables.

Chaque exercice est intégré avec :

- ses **objets SQL** (tables, schémas, fonctions si nécessaire) ;
- ses **jeux de données de seed** ;
- sa **solution SQL** ;

<p align="center">• • •</p>

## Organisation du projet SSDT

Le projet `LeetCodeSqlPractice.Database` est structuré par responsabilité :

* **Schemas**
  Contient les schémas SQL dédiés aux exercices LeetCode afin d'isoler les objets entre eux.

* **Tables**
  Définit les tables nécessaires à chaque exercice.

* **Functions**
  Contient les fonctions SQL requises par certains exercices.

* **SeedData**
  Regroupe les scripts d'alimentation de données de test.

* **Scripts / Script.PostDeployment.sql**
  Orchestration du chargement des jeux de données après déploiement.

* **Solutions**
  Contient les requêtes de résolution des exercices, rédigées en T-SQL SQL Server.

**Pourquoi utiliser un schéma par exercice ?**

Sur LeetCode, plusieurs exercices utilisent des noms de tables génériques comme `Employee`, `Person`, `Address`, `Logs`, etc.
Pour éviter les conflits de nommage dans une base locale unique, ce projet utilise un **schéma dédié par exercice**.
Cette approche permet :

* d'héberger plusieurs exercices dans la même base ;
* d'éviter les collisions entre objets ;
* de garder une structure claire et évolutive.

## Exercices

Voici quelques exercices déjà présents dans le projet :

## 🚧 Travaux en cours 
![Status](https://img.shields.io/badge/Status-In%20Progress-green)

Ajouter une section avec la liste des exercices LeetCode SQL intégrés dans le projet.

* [175. Combine Two Tables](https://leetcode.com/problems/combine-two-tables/description/)
* [176. Second Highest Salary](https://leetcode.com/problems/second-highest-salary/description/)
* [177. Nth Highest Salary](https://leetcode.com/problems/nth-highest-salary/description/)
* [178. Rank Scores](https://leetcode.com/problems/rank-scores/description/)

Le dépôt a vocation à s'enrichir progressivement avec d'autres exercices SQL issus de ma sélection LeetCode.

<p align="center">• • •</p>

## Exécution locale

### Prérequis

* Visual Studio avec le support **SQL Server Data Tools**
* un accès à une instance locale SQL Server

### Stack technique

- **SQL Server 2019 Developer Edition**
- **SSDT (SQL Server Data Tools)**
- **Visual Studio 2022**
- **T-SQL**

### Déploiement

1. Cloner le dépôt :
2. Ouvrir la solution dans Visual Studio.
3. Publier le projet `LeetCodeSqlPractice.Database` vers une base locale SQL Server.
4. Le script `Script.PostDeployment.sql` charge automatiquement les données de seed.
5. Exécuter les requêtes présentes dans le dossier `Solutions` pour tester les résultats.

<p align="center">• • •</p>

### 🔗 **Accéder à la liste complète:** [LeetCode Favorite List](https://leetcode.com/problem-list/wt2jbiz6/)

### 🔗 **Profil:** [![LeetCode](https://img.shields.io/badge/LeetCode-sferrer--dev-orange?logo=leetcode)](https://leetcode.com/u/sferrer-dev/)

![LeetCode Stats](https://leetcode.card.workers.dev/sferrer-dev?theme=dark&font=baloo&extension=null)
