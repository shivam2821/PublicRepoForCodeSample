# 02 — SQL Server Reporting Services (SSRS)

This project demonstrates a paginated Sales Performance report built with **SQL Server Reporting Services (SSRS)** and SQL Server. Reporting scope is SSRS only.

## Report objective

Provide sales managers with a parameter-driven report showing shipped revenue, order volume, average order value, monthly performance, and customer/region detail.

## Report layout

1. **Summary:** report title, selected date range, KPI summary, and monthly revenue chart.
2. **Customer performance:** region, customer, shipped order count, shipped revenue, and average order value.
3. **Detail/drill-through:** navigate from a customer summary row to the selected customer's order-level detail.

## KPIs

| KPI | Definition |
|---|---|
| Shipped Revenue | Sum of quantity × unit price for shipped orders |
| Shipped Orders | Distinct count of shipped order IDs |
| Average Order Value | Shipped revenue divided by shipped order count |
| Active Customers | Distinct customers with at least one shipped order in the selected period |

Cancelled and pending orders are excluded from shipped-sales KPIs.

## Repository files

- `datasets.sql` — sample SQL datasets for the report. Run after the SQL Server schema and sample-data scripts in [01-SQL-Server](../01-SQL-Server/README.md).
- `SSRS/README.md` — step-by-step report authoring, parameter mapping, deployment, and validation guide.

## SSRS build instructions

1. Open **Visual Studio with the Reporting Services Projects extension** (or Report Builder).
2. Create a Report Server Project named `SalesPerformance`.
3. Add a shared data source named `SalesDemoDS` pointing to the demo SQL Server database. Use Windows/managed credentials or the organization's approved secure credential mechanism; do not commit credentials.
4. Add datasets for KPI summary, monthly trend, customer performance, and customer order detail. Use the query patterns in `datasets.sql`; replace the sample date declarations with report parameters.
5. Create report parameters:
   - `StartDate` — Date/Time, required.
   - `EndDateExclusive` — Date/Time, required; use an exclusive upper bound.
   - `Region` — Text, optional; allow NULL/blank to mean all regions.
   - `CustomerId` — Integer, used by the drill-through detail report.
6. Build KPI textboxes, a monthly column/line chart, and a customer tablix. Add sorting, totals, number formats, page headers/footers, and drill-through actions.
7. Preview with multiple date ranges and regions. Reconcile every total with the underlying SQL query.
8. Deploy to a development report server, verify data-source credentials and permissions, then promote through the organization's release process.

## Parameter and dataset guidance

Use parameterized SQL rather than concatenating user input into query text. Map SSRS parameters to SQL parameters explicitly. For date filtering, use:

```sql
WHERE OrderDate >= @StartDate
  AND OrderDate < @EndDateExclusive
```

For optional region filtering, use a typed parameter and a predicate such as:

```sql
AND (@Region IS NULL OR c.Region = @Region)
```

Set parameter defaults deliberately and validate that StartDate is earlier than EndDateExclusive. Use a separate available-values dataset if you want a Region dropdown.

## Report quality checklist

- [ ] Shared data source uses approved secure authentication.
- [ ] Date parameters use an inclusive start and exclusive end.
- [ ] Optional Region parameter supports all regions.
- [ ] KPI values reconcile with SQL.
- [ ] Customer rows sort by revenue descending.
- [ ] Currency, decimal, date, and null values are formatted consistently.
- [ ] Long reports repeat tablix headers across pages.
- [ ] Report title, parameter selections, page numbers, and run timestamp are shown.
- [ ] Drill-through passes the correct CustomerId and date range.
- [ ] Access permissions are tested with an ordinary report consumer account.
- [ ] Performance is checked with representative data and actual query plans.

## Prerequisites and limitations

- SQL Server 2019+ (or a compatible SQL Server version).
- An SSRS report server or Power BI Report Server configured for native-mode paginated reports, plus Visual Studio Reporting Services Projects extension or Report Builder.
- The repository provides SQL datasets and a build guide; an `.rdl` project and a live report-server deployment are not included yet.
- All sample data is fictional. This is a demonstration project, not a production-ready security or performance certification.
