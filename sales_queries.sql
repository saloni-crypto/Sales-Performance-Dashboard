USE SalesDB;

-- Query 1: Retrieve orders with customer, product and salesperson details

SELECT 
    o.OrderID,
    c.FirstName AS CustomerFirstName,
    c.LastName AS CustomerLastName,
    p.Product,
    p.Price,
    o.Sales,
    e.FirstName AS EmployeeFirstName,
    e.LastName AS EmployeeLastName
FROM Sales.Orders AS o
LEFT JOIN Sales.Customers AS c
    ON o.CustomerID = c.CustomerID
LEFT JOIN Sales.Products AS p
    ON o.ProductID = p.ProductID
LEFT JOIN Sales.Employees AS e
    ON o.SalesPersonID = e.EmployeeID;

-- Query 2: Calculate total sales for each product

SELECT
    p.Product,
    SUM(o.Sales) AS TotalSales
FROM Sales.Orders AS o
LEFT JOIN Sales.Products AS p
    ON o.ProductID = p.ProductID
GROUP BY
    p.Product
ORDER BY
    TotalSales DESC;

-- Query 3: Calculate total sales for each salesperson

SELECT
    e.FirstName + ' ' + e.LastName AS SalesPerson,
    SUM(o.Sales) AS TotalSales
FROM Sales.Orders AS o
LEFT JOIN Sales.Employees AS e
    ON o.SalesPersonID = e.EmployeeID
GROUP BY
    e.FirstName,
    e.LastName
ORDER BY
    TotalSales DESC;

-- Query 4: Calculate total sales by month

SELECT
    YEAR(o.OrderDate) AS SalesYear,
    MONTH(o.OrderDate) AS SalesMonth,
    SUM(o.Sales) AS TotalSales
FROM Sales.Orders AS o
GROUP BY
    YEAR(o.OrderDate),
    MONTH(o.OrderDate)
ORDER BY
    SalesYear,
    SalesMonth;

-- Query 5: Count unique customers

SELECT
    COUNT(DISTINCT CustomerID) AS TotalCustomers
FROM Sales.Customers;

