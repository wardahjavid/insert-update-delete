-- 1
INSERT INTO Suppliers (CompanyName, ContactName, ContactTitle, Address, City, Region, PostalCode, Country, Phone)
VALUES ('Tech Harvest Foods', 'Maria Jensen', 'Sales Manager', '123 Green Lane', 'Portland', 'OR', '97201', 'USA', '555-123-4567');

-- 2
INSERT INTO Products (ProductName, SupplierID, CategoryID, QuantityPerUnit, UnitPrice, UnitsInStock, UnitsOnOrder, ReorderLevel, Discontinued)
VALUES (78, 'New Product', 1, 30, 1, 10.0);

-- 3
SELECT p.ProductID, p.ProductName, s.CompanyName AS Supplier
FROM Products p
LEFT JOIN Suppliers s ON p.SupplierID = s.SupplierID
ORDER BY s.CompanyName, p.ProductName;

-- 4
UPDATE Products
SET UnitPrice = UnitPrice * 1.15
WHERE ProductID = 78;

-- 5
SELECT p.ProductName, p.UnitPrice
FROM Products p
JOIN Suppliers s ON p.SupplierID = s.SupplierID
WHERE s.SupplierID = 30;

-- 6
DELETE FROM Products
WHERE ProductID = 78;

-- 7
DELETE FROM Suppliers
WHERE CompanyName = 'Tech Harvest Foods';

-- 8
SELECT ProductID, ProductName, UnitPrice
FROM Products
ORDER BY ProductName;

-- 9
SELECT SupplierID, CompanyName, Country
FROM Suppliers
ORDER BY CompanyName;

