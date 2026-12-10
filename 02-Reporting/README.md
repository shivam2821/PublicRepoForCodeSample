# 02 — Reporting: SSRS and Power BI

This section provides a reporting specification and reusable SQL datasets suitable for implementation in SSRS or Power BI.

## Example report: Sales Performance

**Audience:** sales managers and operations leads  
**Purpose:** monitor shipped revenue, order volume, average order value, and regional/customer performance.

### KPI definitions

| KPI | Definition |
|---|---|
| Shipped Revenue | Sum of quantity × unit price for shipped orders |
| Shipped Orders | Distinct count of shipped order IDs |
| Average Order Value | Shipped revenue ÷ shipped order count |
| Active Customers | Distinct customers with at least one shipped order in the selected period |

### Suggested report pages

1. **Executive summary:** KPI cards and monthly revenue trend.
2. **Regional performance:** region comparison and drill-through to customer detail.
3. **Customer detail:** sortable table with revenue, order count, and average order value.

### SSRS implementation

- Create shared data source using a managed identity or secured credential store.
- Use the datasets in `datasets.sql` and expose StartDate, EndDateExclusive, and Region parameters.
- Add a tablix for customer detail, a monthly chart, and drill-through navigation.
- Set explicit number/date formats and meaningful accessible titles/alternative text where supported.
- Validate totals against direct SQL results.

### Power BI implementation

- Import or DirectQuery the curated datasets based on data volume and refresh needs.
- Create a proper Date table and one-to-many relationships.
- Define measures rather than relying on implicit aggregations.
- Use slicers for date and region; provide clear titles, alt text, keyboard order, and high-contrast-safe visuals.
- Verify filter interactions and reconcile totals with SQL.

Run `datasets.sql` after the SQL Server schema and sample-data scripts. Values are fictional.
