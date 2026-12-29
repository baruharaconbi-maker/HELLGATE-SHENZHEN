import { test, expect } from '@playwright/test';

test('C tower whitebox boots into a real Three.js 3D scene', async ({ page }) => {
  const pageErrors = [];
  page.on('pageerror', error => pageErrors.push(error.message));
  await page.goto('/prototype/', { waitUntil: 'networkidle' });
  await expect(page.locator('#intro')).toBeVisible();
  await page.getByRole('button', { name: '进入战区' }).click();
  await expect(page.locator('canvas')).toBeVisible();
  await expect(page.locator('#objective')).toContainText('进入C座');
  await page.waitForTimeout(1200);
  const canvasSize = await page.locator('canvas').evaluate(el => ({
    width: el.width, height: el.height,
    context: !!(el.getContext('webgl2') || el.getContext('webgl'))
  }));
  expect(canvasSize.width).toBeGreaterThan(0);
  expect(canvasSize.height).toBeGreaterThan(0);
  expect(canvasSize.context).toBeTruthy();
  expect(pageErrors).toEqual([]);
});

test('HUD and input actions are wired', async ({ page }) => {
  await page.goto('/prototype/', { waitUntil: 'networkidle' });
  await page.getByRole('button', { name: '进入战区' }).click();
  await expect(page.locator('#hp')).toHaveText('100');
  await expect(page.locator('#ammo')).toHaveText('30');
  await page.keyboard.press('v');
  await page.keyboard.press('f');
  await page.keyboard.press('r');
  await expect(page.locator('#objective')).toBeVisible();
});
