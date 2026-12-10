# 03 — WCAG 2.1 AA Accessibility

This sample is a small ASP.NET Core Razor Pages application with semantic HTML, an accessible form, validation messaging, keyboard-friendly navigation, and a manual/automated test plan.

## Run locally

Prerequisite: .NET 8 SDK.

```bash
cd 03-WCAG-Accessibility
dotnet restore
dotnet run
``

Open the local URL printed by ASP.NET Core.

## Accessibility techniques

- Semantic landmarks, heading hierarchy, labels, fieldsets, and native controls.
- Visible keyboard focus and skip link.
- Validation summary and field-level errors associated with their controls.
- Status feedback exposed with an appropriate live region.
- No color-only instructions; responsive layout and reduced-motion-friendly behavior.
- Automated axe checks are included as a suggested test step, not a substitute for manual testing.

## Test plan

See [ACCESSIBILITY-TEST-PLAN.md](./ACCESSIBILITY-TEST-PLAN.md) for keyboard, JAWS, and axe test scenarios.

## Important validation statement

This repository supplies testable examples and a test procedure. It does not claim a completed WCAG conformance audit. Execute the checklist with the target browser and JAWS version, record evidence, and resolve all applicable WCAG 2.1 AA failures before making a conformance claim.
