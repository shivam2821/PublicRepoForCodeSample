# Accessibility Test Plan — WCAG 2.1 AA

## Scope and evidence

Test the feedback form at desktop and mobile viewport sizes. Record:
- Date, tester, operating system, browser and version.
- JAWS version and verbosity/settings used.
- axe DevTools or axe-core version.
- Each finding, affected element, WCAG criterion, severity, screenshot/recording reference, remediation, and retest result.

Do not report a pass until the test has actually been performed in the target environment.

## Keyboard-only scenarios

1. Reload the page and press Tab. Confirm the skip link becomes visible.
2. Activate the skip link and verify focus/navigation reaches the main content.
3. Continue with Tab and Shift+Tab; confirm logical order and visible focus.
4. Use arrow keys to select each radio option in the fieldset.
5. Submit with required fields empty; confirm errors are visible and understandable.
6. Correct the fields and submit; confirm status feedback is announced and visible.
7. Confirm no keyboard trap and all controls work without a pointer.

## JAWS scenarios

1. Start JAWS before loading the page; navigate by headings and landmarks.
2. Confirm the page title, main landmark, and level-one heading are announced meaningfully.
3. Navigate through form controls; verify each input has its visible label announced.
4. Confirm the name hint is available when navigating to the name field.
5. Navigate the rating radio group; verify the legend and selected option are announced.
6. Submit invalid data; inspect the validation summary and field errors. Confirm errors are associated with the relevant fields.
7. Submit valid data; verify the status message is announced once.
8. Repeat in the supported browser/JAWS combination used by the target organization.

## axe automated checks

Run axe DevTools or axe-core against the running page:
- Check WCAG 2.1 A and AA rules.
- Fix all applicable critical, serious, moderate, and minor findings.
- Review every result manually; automated tools cannot determine all accessibility failures.
- Re-run after fixes and retain the report with environment details.

Example browser-console check when axe-core is loaded on the page:

```javascript
axe.run(document, {
  runOnly: { type: "tag", values: ["wcag2a", "wcag2aa", "wcag21a", "wcag21aa"] }
}).then(({ violations }) => console.table(
  violations.map(({ id, impact, description, nodes }) => ({
    id, impact, description, affectedNodes: nodes.length
  }))
));
```

## Manual WCAG review

- 1.1.1: meaningful non-text content has text alternatives.
- 1.3.1: relationships and structure are programmatically determinable.
- 1.3.2: reading and focus order are meaningful.
- 1.4.3: text contrast meets minimum requirements.
- 1.4.10: content reflows at narrow viewport widths without two-dimensional scrolling (except permitted content).
- 1.4.11: non-text control boundaries and focus indicators have sufficient contrast.
- 2.1.1 / 2.1.2: all functionality is keyboard operable; no keyboard trap.
- 2.4.3 / 2.4.7: focus order is logical and focus is visible.
- 2.4.6: headings and labels describe topic or purpose.
- 3.3.1 / 3.3.2: errors are identified and labels/instructions are provided.
- 4.1.2: name, role, and value are programmatically determinable.
- 4.1.3: status messages can be programmatically determined without moving focus.

This checklist is a starter test plan, not a complete legal conformance determination.
