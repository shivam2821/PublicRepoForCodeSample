/* 1. Revenue by customer with joins and aggregation. Cancelled orders excluded. */
SELECT c.CustomerName, c.Region,
       SUM(CONVERT(decimal(18,2), l.Quantity * l.UnitPrice)) AS Revenue,
       COUNT(DISTINCT o.SalesOrderId) AS OrderCount
FROM demo.Customer AS c
JOIN demo.SalesOrder AS o ON o.CustomerId = c.CustomerId
JOIN demo.SalesOrderLine AS l ON l.SalesOrderId = o.SalesOrderId
WHERE o.Status <> 'Cancelled'
GROUP BY c.CustomerName, c.Region
ORDER BY Revenue DESC;
GO

/* 2. CTE plus window functions: monthly revenue and running total. */
WITH MonthlySales AS
(
    SELECT DATEFROMPARTS(YEAR(o.OrderDate), MONTH(o.OrderDate), 1) AS SalesMonth,
           SUM(l.Quantity * l.UnitPrice) AS Revenue
    FROM demo.SalesOrder AS o
    JOIN demo.SalesOrderLine AS l ON l.SalesOrderId = o.SalesOrderId
    WHERE o.Status = 'Shipped'
    GROUP BY DATEFROMPARTS(YEAR(o.OrderDate), MONTH(o.OrderDate), 1)
)
SELECT SalesMonth, Revenue,
       SUM(Revenue) OVER (ORDER BY SalesMonth ROWS UNBOUNDED PRECEDING) AS RunningRevenue,
       LAG(Revenue) OVER (ORDER BY SalesMonth) AS PreviousMonthRevenue
FROM MonthlySales
ORDER BY SalesMonth;
GO

/* 3. Rank products by shipped revenue within category. */
WITH ProductRevenue AS
(
    SELECT p.Category, p.ProductName,
           SUM(l.Quantity * l.UnitPrice) AS Revenue
    FROM demo.Product AS p
    JOIN demo.SalesOrderLine AS l ON l.ProductId = p.ProductId
    JOIN demo.SalesOrder AS o ON o.SalesOrderId = l.SalesOrderId
    WHERE o.Status = 'Shipped'
    GROUP BY p.Category, p.ProductName
)
SELECT Category, ProductName, Revenue,
       DENSE_RANK() OVER (PARTITION BY Category ORDER BY Revenue DESC) AS CategoryRank
FROM ProductRevenue
ORDER BY Category, CategoryRank;
GO

/* 4. SARGable date filtering: half-open interval includes all times on end date
   when OrderDate is datetime; this demo uses date but the pattern scales. */
DECLARE @StartDate date = '2026-01-01';
DECLARE @EndDateExclusive date = '2026-04-01';

SELECT SalesOrderId, CustomerId, OrderDate, Status
FROM demo.SalesOrder
WHERE OrderDate >= @StartDate
  AND OrderDate < @EndDateExclusive
ORDER BY OrderDate;
GO
