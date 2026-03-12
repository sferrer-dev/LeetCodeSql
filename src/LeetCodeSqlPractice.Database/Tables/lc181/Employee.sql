CREATE TABLE lc181.Employee
(
    id        INT           NOT NULL PRIMARY KEY,
    name      NVARCHAR(50)  NOT NULL,
    salary    INT           NOT NULL,
    managerId INT           NULL
);
