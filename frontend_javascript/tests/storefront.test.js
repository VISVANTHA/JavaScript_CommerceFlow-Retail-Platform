import { test } from 'node:test';
import assert from 'node:assert/strict';
import { renderStorefront } from '../src/storefront.js';

test('render', () => {
  const html = renderStorefront({ count: 2, revenue: 90, kinds: { small: 1, medium: 1 } });
  assert.match(html, /Orders: 2/);
});
