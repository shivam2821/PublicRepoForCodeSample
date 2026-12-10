CREATE OR ALTER PROCEDURE demo.usp_CustomerSalesSummary
    @StartDate date,
    @EndDateExclusive date,
    @Region nvarchar(40) = NULL
AS
BEGIN
    SET NOCOUNT ON;

    IF @StartDate IS NULL OR @EndDateExclusive IS NULL OR @StartDate >= @EndDateExclusive
        THROW 50001, 'Provide a valid half-open date range.', 1;

    SELECT c.CustomerId, c.CustomerName, c.Region,
           COUNT(DISTINCT o.SalesOrderId) AS ShippedOrderCount,
           SUM(l.Quantity * l.UnitPrice) AS ShippedRevenue
    FROM demo.Customer AS c
    JOIN demo.SalesOrder AS o ON o.CustomerId = c.CustomerId
    JOIN demo.SalesOrderLine AS l ON l.SalesOrderId = o.SalesOrderId
    WHERE o.Status = 'Shipped'
      AND o.OrderDate >= @StartDate
      AND o.OrderDate < @EndDateExclusive
      AND (@Region IS NULL OR c.Region = @Region)
    GROUP BY c.CustomerId, c.CustomerName, c.Region
    ORDER BY ShippedRevenue DESC;
END;
GO

-- Example:
-- EXEC demo.usp_CustomerSalesSummary
--     @StartDate = '2026-01-01',
--     @EndDateExclusive = '2026-04-01',
--     @Region = NULL;
