USE northwind;

-- QUESTION 1
SELECT p.ProductID, p.ProductName, p.UnitPrice, c.CategoryName
FROM `products` p
JOIN categories c
ON p.CategoryID = c.CategoryID;

-- QUESTION 2
SELECT p.ProductID, p.ProductName, p.UnitPrice, s.CompanyName
FROM `products` p
JOIN suppliers s
ON p.SupplierID = s.SupplierID
WHERE p.UnitPrice > 75
ORDER BY ProductName;

-- QUESTION 3
SELECT p.ProductID, p.ProductName, p.UnitPrice, c.CategoryName, s.CompanyName
FROM Products p
JOIN Cartegories c ON p.CatergoryID = c.CartegoryID
JOIN Suppliers s ON p.SupplierID = s.SupplierID
ORDER BY p.ProductName;

-- QUESTION 4
SELECT p.ProductName, c.CategoryName
FROM products p
JOIN categories c on p.CategoryID = c.CategoryID
WHERE p.UnitPrice = (SELECT max(UnitPrice) FROM Products);

-- QUESTION 5
SELECT o.OrderID, o.ShipName, o.ShipAddress, sh.CompanyName
FROM orders o
JOIN shippers sh
ON o.ShipVia = sh.ShipperID
WHERE o.ShipContry = 'Germany';