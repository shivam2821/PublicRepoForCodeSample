/* Dataset 1: Executive KPI summary. Parameters are SSRS/Power BI parameters. */
DECLARE @StartDate date = '2026-01-01';
DECLARE @EndDateExclusive date = '2026-04-01';
DECLARE @Region nvarchar(40) = NULL;

WITH Shipped AS
(
    SELECT o.SalesOrderId, o.CustomerId, o.OrderDate,
           SUM(l.Quantity * l.UnitPrice) AS OrderRevenue
    FROM demo.SalesOrder AS o
    JOIN demo.SalesOrderLine AS l ON l.SalesOrderId = o.SalesOrderId
    WHERE o.Status = 'Shipped'
      AND o.OrderDate >= @StartDate
      AND o.OrderDate < @EndDateExclusive
    GROUP BY o.SalesOrderId, o.CustomerId, o.OrderDate
)
SELECT SUM(s.OrderRevenue) AS ShippedRevenue,
       COUNT(*) AS ShippedOrders,
       COUNT(DISTINCT s.CustomerId) AS ActiveCustomers,
       CAST(SUM(s.OrderRevenue) / NULLIF(COUNT(*),0) AS decimal(18,2)) AS AverageOrderValue
FROM Shipped AS s
JOIN demo.Customer AS c ON c.CustomerId = s.CustomerId
WHERE @Region IS NULL OR c.Region = @Region;
GO

/* Dataset 2: Monthly trend. */
SELECT DATEFROMPARTS(YEAR(o.OrderDate),MONTH(o.OrderDate),1) AS SalesMonth,
       SUM(l.Quantity * l.UnitPrice) AS ShippedRevenue,
       COUNT(DISTINCT o.SalesOrderId) AS ShippedOrders
FROM demo.SalesOrder AS o
JOIN demo.SalesOrderLine AS l ON l.SalesOrderId = o.SalesOrderId
JOIN demo.Customer AS c ON c.CustomerId = o.CustomerId
WHERE o.Status = 'Shipped'
  AND o.OrderDate >= '2026-01-01'
  AND o.OrderDate < '2026-04-01'
GROUP BY DATEFROMPARTS(YEAR(o.OrderDate),MONTH(o.OrderDate),1)
ORDER BY SalesMonth;
GO

/* Dataset 3: Customer drill-through detail. */
SELECT c.CustomerId, c.CustomerName, c.Region,
       COUNT(DISTINCT o.SalesOrderId) AS ShippedOrders,
       SUM(l.Quantity * l.UnitPrice) AS Revenue,
       CAST(SUM(l.Quantity * l.UnitPrice) /
            NULLIF(COUNT(DISTINCT o.SalesOrderId),0) AS decimal(18,2)) AS AverageOrderValue
FROM demo.Customer AS c
JOIN demo.SalesOrder AS o ON o.CustomerId = c.CustomerId
JOIN demo.SalesOrderLine AS l ON l.SalesOrderId = o.SalesOrderId
WHERE o.Status = 'Shipped'
  AND o.OrderDate >= '2026-01-01'
  AND o.OrderDate < '2026-04-01'
GROUP BY c.CustomerId, c.CustomerName, c.Region
ORDER BY Revenue DESC;
GO
