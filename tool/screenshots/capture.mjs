// Captures the README screenshots at 2x from a release web build.
//
//   flutter build web --release
//   (cd build/web && python3 -m http.server 8603)
//   cd tool/screenshots && npm install && npx playwright install chromium && npm run capture
//
// APP_URL        where the build is served (default http://localhost:8603/)
// OUT_DIR        output folder (default ../../docs/screenshots)
// FAKESTORE_DIR  optional: a folder with products.json and img/, saved from
//                https://fakestoreapi.com, to serve instead of the live API
//                (for machines that cannot reach it).

import { chromium } from 'playwright';
import { existsSync, mkdirSync } from 'node:fs';
import { basename, join, resolve } from 'node:path';
import { fileURLToPath } from 'node:url';

const APP_URL = process.env.APP_URL ?? 'http://localhost:8603/';
const OUT = resolve(process.env.OUT_DIR ?? fileURLToPath(new URL('../../docs/screenshots', import.meta.url)));
const FAKESTORE_DIR = process.env.FAKESTORE_DIR;
mkdirSync(OUT, { recursive: true });

const browser = await chromium.launch();

async function session({ scheme = 'light', width = 390, height = 844 } = {}) {
  const context = await browser.newContext({
    viewport: { width, height },
    deviceScaleFactor: 2,
    colorScheme: scheme,
  });
  if (FAKESTORE_DIR) {
    await context.route('https://fakestoreapi.com/products', (route) =>
      route.fulfill({ path: join(FAKESTORE_DIR, 'products.json'), contentType: 'application/json',
        headers: { 'access-control-allow-origin': '*' } }));
    await context.route('https://fakestoreapi.com/img/**', (route) => {
      const file = join(FAKESTORE_DIR, 'img', basename(new URL(route.request().url()).pathname));
      return existsSync(file) ? route.fulfill({ path: file, headers: { 'access-control-allow-origin': '*' } }) : route.abort();
    });
  }
  const page = await context.newPage();
  page.on('response', (r) => { if (r.url().includes('fakestoreapi.com/products')) console.log('products API:', r.status()); });
  page.on('requestfailed', (r) => { if (r.url().includes('fakestoreapi')) console.log('request failed:', r.url(), r.failure()?.errorText); });
  await page.goto(APP_URL);
  // Flutter web draws to a canvas; its accessibility tree gives Playwright
  // real buttons to click. Turn it on once the app has started.
  for (let i = 0; i < 20; i++) {
    await page.waitForTimeout(1000);
    await page.evaluate(() => document.querySelector('flt-semantics-placeholder')?.click());
    if (await page.getByRole('button', { name: 'Cart' }).count()) break;
  }
  await settle(page);
  return { context, page };
}

// Wait until product photos have arrived (network idle) and painted.
async function settle(page) {
  await page.waitForLoadState('networkidle').catch(() => {});
  await page.waitForTimeout(1500);
}

async function shot(page, name) {
  await page.mouse.move(1, 1);
  await page.waitForTimeout(400);
  await page.screenshot({ path: `${OUT}/${name}.jpg`, type: 'jpeg', quality: 82 });
  console.log('saved', name);
}

const button = (page, name) => page.getByRole('button', { name }).first();

// Flutter only puts tiles near the viewport into the accessibility tree, so
// scroll the grid until the product shows up.
async function scrollTo(page, name) {
  for (let i = 0; i < 15 && !(await button(page, name).count()); i++) {
    await page.mouse.move(page.viewportSize().width / 2, page.viewportSize().height * 0.6);
    await page.mouse.wheel(0, 400);
    await page.waitForTimeout(500);
  }
}

async function scrollToTop(page) {
  await page.mouse.move(page.viewportSize().width / 2, page.viewportSize().height * 0.6);
  await page.mouse.wheel(0, -20000);
  await page.waitForTimeout(800);
}

async function openProduct(page, name) {
  await scrollTo(page, name);
  try {
    await button(page, name).click({ timeout: 15000 });
  } catch (e) {
    await page.screenshot({ path: `${OUT}/failure.png` });
    const labels = await page.evaluate(() =>
      [...document.querySelectorAll('flt-semantics[role="button"]')].map((e) => e.getAttribute('aria-label') ?? e.textContent));
    console.error('Buttons on screen:', labels);
    throw e;
  }
  await page.waitForTimeout(1200);
  await settle(page);
}

async function back(page) {
  await page.goBack();
  await page.waitForTimeout(1200);
}

async function tour(page, suffix) {
  await shot(page, `home${suffix}`);

  // Fill the cart with a few products, so the cart screen shows real lines.
  for (const name of [/Backpack/, /Slim Fit/, /SanDisk/]) {
    await openProduct(page, name);
    if (name.source === 'Backpack') await shot(page, `product${suffix}`);
    await button(page, /Add to cart|Add another/).click();
    await page.waitForTimeout(1500);
    await back(page);
  }
  await button(page, /^Cart/).click();
  await page.waitForTimeout(1200);
  await settle(page);
  await shot(page, `cart${suffix}`);
  await back(page);

  await scrollToTop(page);
  await page.getByRole('checkbox', { name: /electronics/i }).or(button(page, /^Electronics$/)).first().click();
  await page.waitForTimeout(800);
  await settle(page);
  await shot(page, `category${suffix}`);
}

for (const [scheme, suffix] of [['light', ''], ['dark', '-dark']]) {
  const { context, page } = await session({ scheme });
  await tour(page, suffix);
  await context.close();
}

{
  const { context, page } = await session({ width: 1280, height: 800 });
  await shot(page, 'desktop-home');
  await openProduct(page, /Backpack/);
  await shot(page, 'desktop-product');
  await context.close();
}

await browser.close();
