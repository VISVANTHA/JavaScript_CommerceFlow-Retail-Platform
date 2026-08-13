import { test } from 'node:test';
import assert from 'node:assert/strict';
import { classifyOrder, orderStats } from '../src/orders.js';

test('classify', () => {
  assert.equal(classifyOrder(10), 'small');
  assert.equal(classifyOrder(800), 'wholesale');
});

test('stats', () => {
  const s = orderStats([{ total: 10 }, { total: 80 }]);
  assert.equal(s.count, 2);
});
