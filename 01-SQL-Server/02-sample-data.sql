/* Fictional demonstration data. Run after 01-schema.sql. */
INSERT INTO demo.Customer (CustomerName, Region) VALUES
(N'Northwind Design',N'South'),(N'Contoso Retail',N'West'),
(N'Fabrikam Services',N'East'),(N'Adventure Works Demo',N'South');

INSERT INTO demo.Product (ProductName,Category,UnitPrice) VALUES
(N'Laptop Stand',N'Accessories',49.00),(N'USB-C Dock',N'Accessories',129.00),
(N'Monitor 27 inch',N'Displays',279.00),(N'Wireless Keyboard',N'Peripherals',79.00),
(N'Webcam HD',N'Peripherals',59.00);

INSERT INTO demo.SalesOrder (CustomerId,OrderDate,Status) VALUES
(1,'2026-01-05','Shipped'),(2,'2026-01-12','Shipped'),
(1,'2026-02-03','Pending'),(3,'2026-02-14','Shipped'),
(4,'2026-03-02','Cancelled'),(2,'2026-03-18','Shipped'),
(3,'2026-04-06','Pending');

INSERT INTO demo.SalesOrderLine (SalesOrderId,ProductId,Quantity,UnitPrice) VALUES
(1,1,2,49.00),(1,2,1,129.00),(2,3,2,279.00),
(3,4,3,79.00),(4,2,2,129.00),(4,5,1,59.00),
(5,1,1,49.00),(6,3,1,279.00),(6,4,2,79.00),
(7,5,4,59.00);
GO
