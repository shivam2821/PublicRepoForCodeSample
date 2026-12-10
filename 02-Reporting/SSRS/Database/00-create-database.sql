IF DB_ID(N'SalesDemo') IS NULL CREATE DATABASE SalesDemo;
GO
USE SalesDemo;
GO
IF OBJECT_ID(N'dbo.SalesSummary', N'U') IS NOT NULL DROP TABLE dbo.SalesSummary;
GO
CREATE TABLE dbo.SalesSummary
(
    SalesId int IDENTITY(1,1) PRIMARY KEY,
    SaleDate date NOT NULL,
    Region nvarchar(50) NOT NULL,
    CustomerName nvarchar(100) NOT NULL,
    Amount decimal(12,2) NOT NULL
);
GO
INSERT dbo.SalesSummary (SaleDate, Region, CustomerName, Amount)
VALUES
('2026-01-05',N'West',N'Contoso',12500.00),
('2026-01-18',N'East',N'Northwind',8400.00),
('2026-02-03',N'West',N'Fabrikam',9700.00),
('2026-02-14',N'South',N'Adventure Works',15300.00),
('2026-03-02',N'East',N'Contoso',11200.00),
('2026-03-20',N'South',N'Northwind',7600.00);
GO
