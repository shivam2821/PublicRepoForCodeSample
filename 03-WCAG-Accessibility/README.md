# 03 — WCAG 2.1 AA Accessibility Demo

A runnable ASP.NET Core Razor Pages application demonstrating accessible form design, server-side validation, keyboard navigation, focus management, and screen-reader-friendly status/error messaging.

## Open and run in Visual Studio

### Prerequisites

- Visual Studio 2022 (17.8 or later) with the **ASP.NET and web development** workload.
- .NET 8 SDK/runtime.
- A supported browser. JAWS testing requires a licensed JAWS installation; it is not bundled.

### Run

1. Clone this repository.
2. Open `03-WCAG-Accessibility/AccessibilityDemo.sln` in Visual Studio.
3. Set **AccessibilityDemo** as the startup project if it is not selected.
4. Select the HTTPS launch profile and press **F5** (or Ctrl+F5).
5. The application opens in your browser. You can also run it from a terminal:

```bash
cd 03-WCAG-Accessibility
dotnet restore AccessibilityDemo.sln
dotnet run --project AccessibilityDemo.csproj
```

Use the local URL printed in the terminal.

## Solution structure

- `AccessibilityDemo.sln` — Visual Studio solution.
- `AccessibilityDemo.csproj` — ASP.NET Core application project.
- `Pages/` — Razor Pages, feedback form, and error page.
- `wwwroot/css/site.css` — responsive styles and visible focus treatment.
- `tests/` — Playwright browser tests with axe-core accessibility scans.

## What to try

- Navigate using Tab and Shift+Tab; the skip link appears when focused.
- Submit the form empty and review the validation summary and field-level messages.
- Complete the form and confirm the success status is announced.
- Resize the browser to a narrow viewport and use keyboard-only navigation.

The sample does not save or log submitted personal data.

## Run automated accessibility tests

Prerequisites: Node.js 20 or later.

Start the application in one terminal:

```bash
cd 03-WCAG-Accessibility
dotnet run --project AccessibilityDemo.csproj --urls http://127.0.0.1:5080
```

In a second terminal:

```bash
cd 03-WCAG-Accessibility/tests
npm install
npx playwright install chromium
npm test
```

The Playwright suite uses axe-core against WCAG 2.1 A/AA rules and verifies basic form validation and successful submission. The first run downloads Chromium.

## JAWS manual test

1. Start JAWS before opening the app in Chrome or Edge.
2. Use Insert+F6 to review headings and Insert+F3 to review page landmarks (JAWS commands may vary by version).
3. Navigate the form with Tab and arrow keys. Confirm labels, required state, hints, and radio-group legend are announced.
4. Submit an empty form. Confirm the error summary receives focus and the field errors are discoverable.
5. Submit valid values. Confirm the status message is announced.
6. Record browser, JAWS version, findings, evidence, and retest results in [ACCESSIBILITY-TEST-PLAN.md](./ACCESSIBILITY-TEST-PLAN.md).

## Important: testing is not certification

The source includes accessibility-oriented implementation patterns and automated/manual test instructions. No actual JAWS session or axe run is claimed here. Automated checks cannot establish full WCAG conformance; manually review keyboard behavior, screen-reader output, zoom/reflow, contrast, and all applicable WCAG 2.1 AA criteria before making a conformance claim.
