CREATE TABLE [lc175].[Address]
(
    addressId INT           NOT NULL PRIMARY KEY,
    personId  INT           NULL,
    city      NVARCHAR(50)  NULL,
    state     NVARCHAR(50)  NULL
);