DROP TABLE Orders;
DROP TABLE Customers;
DROP TABLE Shippers;

CREATE TABLE Customers (
	CustID INT PRIMARY KEY,
	CustName NVARCHAR(255),
	BirthDate DATETIME,
	Country NVARCHAR(255)
);

CREATE TABLE Shippers (
	ShipperID INT PRIMARY KEY IDENTITY(1, 1),
	ShipperName NVARCHAR(255),
);

CREATE TABLE Orders (
	OrderID INT PRIMARY KEY IDENTITY(1, 1),
	CustID INT,
	OrderDate DATETIME,
	ShipperID INT,

	CONSTRAINT FK_CustID FOREIGN KEY (CustID) REFERENCES Customers(CustID),
	CONSTRAINT FK_ShipperID FOREIGN KEY (ShipperID) REFERENCES Shippers(ShipperID),
);

INSERT INTO Customers(CustID ,CustName, BirthDate, Country) 
VALUES
	(1, N'Davolio Nancy', '12/8/1968', N'Germany'),
	(2, N'Fuller Andrew', '2/19/1952', N'Mexico'),
	(3, N'Leverling Janet', '8/30/1963', N'Mexico'),
	(77, N'Alex Smith', '8/27/2002', N'VietNam');

INSERT INTO Shippers(ShipperName)
VALUES 
	(N'Peter'),
	(N'Pop'),
	(N'Joe');

INSERT INTO Orders(CustID, OrderDate, ShipperID)
VALUES
	(2, '2013-09-18', 3),
	(3, '2013-09-19', 1),
	(77, '2013-09-20', 2);

SELECT * FROM Shippers;
SELECT * FROM Orders;
SELECT * FROM Customers;


------------------------------ UNIT 3: PART 1 ----------------------------------

-- INNER JOIN
SELECT C.CustName, O.OrderID FROM Customers AS C 
	INNER JOIN Orders AS O ON C.CustID = O.CustID;

-- LEFT JOIN
SELECT C.CustName, O.OrderID FROM Customers AS C 
	LEFT JOIN Orders AS O ON C.CustID = O.CustID;

-- RIGHT JOIN
SELECT C.CustName, O.OrderID FROM Customers AS C 
	RIGHT JOIN Orders AS O ON C.CustID = O.CustID;

-- FULL JOIN
SELECT C.CustName, O.OrderID FROM Customers AS C 
	FULL JOIN Orders AS O ON C.CustID = O.CustID;

-- CROSS JOIN
SELECT C.CustName, O.OrderID FROM Customers AS C 
	CROSS JOIN Orders AS O;

-- SELF JOIN
-- SELF JOIN: INNER JOIN

-- SELF JOIN: OUTER JOIN

-- SELF JOIN: CROSS JOIN

-- EXCLUDING JOIN
-- EXCLUDING JOIN: LEFT JOIN

-- EXCLUDING JOIN: RIGHT JOIN

-- EXCLUDING JOIN: OUTER JOIN

-- JOIN THREE OR MORE TABLES

----------------------------- UNIT 3: PART 2 SUBQUERIES -----------------------------

CREATE TABLE Store_Information (
	Store_Name NVARCHAR(255),
	Sales INT,
	Txn_Date DATETIME
)

CREATE TABLE Geography (
	Region_Name NVARCHAR(255),
	Store_Name NVARCHAR(255),
)

SELECT SUM(Sales) AS Sale_Sum FROM Store_Information
WHERE Store_Name IN (
	SELECT Store_Name FROM Geography WHERE Region_Name = 'West'
)















