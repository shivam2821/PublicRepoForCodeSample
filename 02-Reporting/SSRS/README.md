# SSRS Sales Performance Report — Build Guide

This folder documents the SSRS paginated report deliverable for the portfolio. The report uses SQL Server as its data source and supports date and region filtering.

## Create the report

1. In Visual Studio, install the **Microsoft Reporting Services Projects** extension.
2. Create a **Report Server Project** named `SalesPerformance`.
3. Add a shared data source named `SalesDemoDS` for the demo database. Keep credentials outside source control.
4. Add the datasets described below using the SQL in [../datasets.sql](../datasets.sql) as the starting point.
5. Create report parameters and map them to query parameters.
6. Design the summary, trend, and customer-detail regions.
7. Preview, reconcile, and deploy to a development SSRS instance.

## Report parameters

| Parameter | SSRS data type | Required | Purpose |
|---|---|---:|---|
| StartDate | Date/Time | Yes | Inclusive beginning of reporting period |
| EndDateExclusive | Date/Time | Yes | Exclusive end of reporting period |
| Region | Text | No | Optional region filter; NULL means all regions |
| CustomerId | Integer | For detail report | Customer selected for drill-through |

Validate that StartDate is earlier than EndDateExclusive. A Region available-values dataset can populate a dropdown.

## Datasets

### 1. dsKpiSummary

Returns shipped revenue, shipped orders, active customers, and average order value for the selected period and region.

### 2. dsMonthlyTrend

Returns monthly shipped revenue and shipped order count. Bind SalesMonth to the chart category and ShippedRevenue to the value series.

### 3. dsCustomerPerformance

Returns one row per customer with region, shipped order count, revenue, and average order value. Bind this dataset to a tablix sorted by revenue descending.

### 4. dsCustomerOrderDetail

Create a drill-through detail report filtered by CustomerId, StartDate, and EndDateExclusive. Show order date, order number, order status, and line-level amounts. Keep the same shipped-order business rule if reconciling against shipped KPIs.

## Parameterized SQL patterns

Use typed query parameters, not string concatenation.

```sql
WHERE o.OrderDate >= @StartDate
  AND o.OrderDate < @EndDateExclusive
  AND (@Region IS NULL OR c.Region = @Region)
```

For the detail report, add:

```sql
AND o.CustomerId = @CustomerId
```

Map each report parameter to the corresponding dataset query parameter in Dataset Properties. If blank Region is used in the UI, convert it to database NULL using the parameter's null/blank settings or an explicit report expression.

## Suggested layout

- Header: Sales Performance, selected period, selected region, execution date.
- KPI row: four textboxes with currency/count formatting.
- Trend: monthly column chart for shipped revenue.
- Detail: customer tablix with sortable columns and group/total rows.
- Drill-through: customer name action opens the detail report and passes CustomerId and date parameters.
- Footer: page number and report name.

## Validation before publishing

- [ ] Run SQL datasets directly and compare the result with SSRS.
- [ ] Test a one-day range, multi-month range, and invalid date range.
- [ ] Test all regions and one selected region.
- [ ] Verify cancelled and pending orders are excluded from shipped metrics.
- [ ] Test a customer with no shipped orders in the selected period.
- [ ] Confirm drill-through parameter mapping.
- [ ] Check page breaks, repeated tablix headers, print/PDF rendering, and export to Excel.
- [ ] Test report access with a least-privilege user.
- [ ] Review query execution plans and report rendering time with representative data.

## Deployment notes

Deploy first to a development report server. Configure the shared data source and folder/report permissions on the server. Do not store passwords, production connection strings, or sensitive data in this repository.

**Status:** This is an implementation guide and SQL-backed sample. No actual SSRS server execution or deployment is claimed by this repository.
