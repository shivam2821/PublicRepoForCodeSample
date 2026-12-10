/*
  Demo sales schema — SQL Server 2019+
  Run in a dedicated development database.
*/
IF SCHEMA_ID(N'demo') IS NULL EXEC(N'CREATE SCHEMA demo');
GO

DROP TABLE IF EXISTS demo.SalesOrderLine;
DROP TABLE IF EXISTS demo.SalesOrder;
DROP TABLE IF EXISTS demo.Product;
DROP TABLE IF EXISTS demo.Customer;
GO

CREATE TABLE demo.Customer
(
    CustomerId  int IDENTITY(1,1) CONSTRAINT PK_Customer PRIMARY KEY,
    CustomerName nvarchar(120) NOT NULL,
    Region       nvarchar(40) NOT NULL,
    CreatedAt    datetime2(0) NOT NULL CONSTRAINT DF_Customer_CreatedAt DEFAULT SYSUTCDATETIME()
);
GO

CREATE TABLE demo.Product
(
    ProductId   int IDENTITY(1,1) CONSTRAINT PK_Product PRIMARY KEY,
    ProductName nvarchar(120) NOT NULL,
    Category    nvarchar(60) NOT NULL,
    UnitPrice   decimal(12,2) NOT NULL,
    IsActive    bit NOT NULL CONSTRAINT DF_Product_IsActive DEFAULT (1),
    CONSTRAINT CK_Product_UnitPrice CHECK (UnitPrice >= 0)
);
GO

CREATE TABLE demo.SalesOrder
(
    SalesOrderId int IDENTITY(1,1) CONSTRAINT PK_SalesOrder PRIMARY KEY,
    CustomerId   int NOT NULL,
    OrderDate    date NOT NULL,
    Status       varchar(20) NOT NULL,
    CONSTRAINT FK_SalesOrder_Customer FOREIGN KEY (CustomerId) REFERENCES demo.Customer(CustomerId),
    CONSTRAINT CK_SalesOrder_Status CHECK (Status IN ('Pending','Shipped','Cancelled'))
);
GO

CREATE TABLE demo.SalesOrderLine
(
    SalesOrderLineId int IDENTITY(1,1) CONSTRAINT PK_SalesOrderLine PRIMARY KEY,
    SalesOrderId     int NOT NULL,
    ProductId        int NOT NULL,
    Quantity         int NOT NULL,
    UnitPrice        decimal(12,2) NOT NULL,
    CONSTRAINT FK_SalesOrderLine_Order FOREIGN KEY (SalesOrderId) REFERENCES demo.SalesOrder(SalesOrderId),
    CONSTRAINT FK_SalesOrderLine_Product FOREIGN KEY (ProductId) REFERENCES demo.Product(ProductId),
    CONSTRAINT CK_SalesOrderLine_Quantity CHECK (Quantity > 0),
    CONSTRAINT CK_SalesOrderLine_UnitPrice CHECK (UnitPrice >= 0)
);
GO

-- Supports customer order history and date-range reporting.
CREATE INDEX IX_SalesOrder_Customer_OrderDate
    ON demo.SalesOrder(CustomerId, OrderDate DESC)
    INCLUDE (Status);

-- Supports order-to-line lookups and product-level reporting.
CREATE INDEX IX_SalesOrderLine_Order
    ON demo.SalesOrderLine(SalesOrderId)
    INCLUDE (ProductId, Quantity, UnitPrice);
GO
