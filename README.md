# Technical Portfolio

A practical code-sample portfolio demonstrating SQL Server development, reporting design, and accessible web application development.

## Portfolio areas

| Area | What it demonstrates |
|---|---|
| [01 — SQL Server](./01-SQL-Server/README.md) | Relational schema design, sample data, joins, CTEs, window functions, stored procedures, and indexing considerations |
| [02 — Reporting](./02-Reporting/README.md) | Reporting requirements, reusable SQL datasets, KPI definitions, parameterized reports, and dashboard design |
| [03 — WCAG Accessibility](./03-WCAG-Accessibility/README.md) | Semantic HTML, keyboard access, accessible forms, screen-reader guidance, and automated axe testing |

## Technology

- SQL Server / T-SQL
- Reporting concepts applicable to SSRS and Power BI
- ASP.NET Core / C#
- HTML, CSS, JavaScript
- WCAG 2.1 Level AA, keyboard testing, JAWS test scenarios, axe

## Getting started

1. Start with each folder's README for prerequisites and run instructions.
2. Run the SQL scripts in order: schema, sample data, then query examples.
3. Review the reporting dataset queries and KPI definitions before implementing them in SSRS or Power BI.
4. Run the accessibility demo locally and follow the keyboard, screen-reader, and axe test checklist.

## Accessibility testing note

The repository includes a repeatable manual test plan for JAWS and automated checks using axe. A test plan is not a claim that a particular browser/screen-reader combination has been executed. Record actual browser, assistive-technology versions, date, findings, and retest results when performing validation.

## Sample data and privacy

All sample names, customers, orders, and amounts are fictional and created for demonstration. Do not add production data, credentials, connection strings, or personal information.

## Author

Code samples prepared as a technical portfolio for demonstrating practical development and accessibility skills.
