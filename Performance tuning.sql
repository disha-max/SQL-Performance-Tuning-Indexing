RESTORE DATABASE BankingDB WITH RECOVERY;
use BankingDB;

SELECT COUNT(*) FROM Accounts;

SET NOCOUNT ON;

DECLARE @i INT = 1;

WHILE @i <= 10000
BEGIN
    INSERT INTO Customers (Name, City)
    VALUES ('User' + CAST(@i AS NVARCHAR), 'City' + CAST(@i % 10 AS NVARCHAR));

    INSERT INTO Accounts (CustomerID, Balance)
    VALUES (@i, RAND() * 100000);

    SET @i = @i + 1;
END

SELECT COUNT(*) AS TotalAccounts FROM Accounts;

SELECT * 
FROM Accounts
WHERE Balance > 50000;


SET STATISTICS IO ON;
SET STATISTICS TIME ON;


CREATE NONCLUSTERED INDEX idx_Balance
ON Accounts (Balance);

SELECT * 
FROM Accounts
WHERE Balance > 50000;


CREATE NONCLUSTERED INDEX idx_Customer_Balance
ON Accounts (CustomerID, Balance);


SELECT * 
FROM Accounts
WHERE CustomerID = 5000 AND Balance > 10000;

DROP INDEX idx_Balance ON Accounts;