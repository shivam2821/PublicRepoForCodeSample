# SSRS — Sales Performance solution

This folder contains a Visual Studio solution for a small SQL Server Reporting Services (SSRS) report.

## Files

- `SalesPerformance.sln` — open this solution in Visual Studio 2022.
- `SalesPerformance.rptproj` — SSRS report project.
- `DataSources/SalesDemoDS.rds` — shared SQL Server data source.
- `Reports/SalesPerformance.rdl` — report definition.
- `Database/00-create-database.sql` — creates and seeds the demo database.

## Prerequisites

1. Visual Studio 2022.
2. **Microsoft Reporting Services Projects** extension for Visual Studio.
3. SQL Server Database Engine (local instance or accessible server).
4. SSRS server/report portal if you want to deploy the report.

## Run locally

1. In SQL Server Management Studio (SSMS), execute `Database/00-create-database.sql` against your SQL Server instance. This creates `SalesDemo` and sample rows.
2. Open `SalesPerformance.sln` in Visual Studio.
3. In Solution Explorer, open `DataSources/SalesDemoDS.rds` and change the server name in the connection string from `localhost` to your SQL Server instance if needed. The default uses Windows Integrated Security.
4. Open `Reports/SalesPerformance.rdl`, preview it, and confirm the connection succeeds.
5. To deploy, set the project **TargetServerURL** to your SSRS Report Server URL (not the web portal URL), then right-click the project and choose **Deploy**.

## Troubleshooting

- If Visual Studio says the project type is unsupported, install the **Microsoft Reporting Services Projects** extension and restart Visual Studio.
- If your SQL Server is a named instance, use e.g. `localhost\\SQLEXPRESS` in the data source connection string.
- Preview requires a reachable SQL Server and valid Windows permissions.
- Deployment requires a configured SSRS instance and appropriate permissions.

This is a starter project intended to be opened and configured locally. The report has not been executed against your SQL Server/SSRS instance in this environment; validate it in Visual Studio before using it as evidence of a successful report run.
