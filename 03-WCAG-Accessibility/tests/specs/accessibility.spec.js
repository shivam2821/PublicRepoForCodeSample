const { test, expect } = require('@playwright/test');
const AxeBuilder = require('@axe-core/playwright').default;

test('feedback page has no axe WCAG 2.1 A/AA violations', async ({ page }) => {
  await page.goto('/');
  const results = await new AxeBuilder({ page })
    .withTags(['wcag2a', 'wcag2aa', 'wcag21a', 'wcag21aa'])
    .analyze();

  expect(results.violations, JSON.stringify(results.violations, null, 2)).toEqual([]);
});

test('keyboard skip link moves to main content', async ({ page }) => {
  await page.goto('/');
  await page.keyboard.press('Tab');
  const skipLink = page.getByRole('link', { name: 'Skip to main content' });
  await expect(skipLink).toBeFocused();
  await page.keyboard.press('Enter');
  await expect(page.locator('#main-content')).toBeVisible();
});

test('empty submission displays accessible validation errors', async ({ page }) => {
  await page.goto('/');
  await page.getByRole('button', { name: 'Submit feedback' }).click();
  await expect(page.getByRole('heading', { name: 'There is a problem with your submission' })).toBeVisible();
  await expect(page.getByText('Enter your full name.')).toBeVisible();
  await expect(page.getByText('Enter your email address.')).toBeVisible();
  await expect(page.getByText('Choose an experience rating.')).toBeVisible();
});

test('valid submission announces a success status', async ({ page }) => {
  await page.goto('/');
  await page.getByLabel('Full name').fill('Alex Example');
  await page.getByLabel('Email address').fill('alex@example.com');
  await page.getByLabel('Great').check();
  await page.getByRole('button', { name: 'Submit feedback' }).click();
  await expect(page.getByRole('status')).toHaveText('Thank you. Your feedback was received in this demo.');
});
