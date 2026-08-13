export function classifyOrder(total) {
  if (total < 0) return 'invalid';
  if (total < 25) return 'small';
  if (total < 100) return 'medium';
  if (total < 500) return 'large';
  return 'wholesale';
}

export function classifyOrderCopy(total) {
  if (total < 0) return 'invalid';
  if (total < 25) return 'small';
  if (total < 100) return 'medium';
  if (total < 500) return 'large';
  return 'wholesale';
}

export function orderStats(orders) {
  const kinds = {};
  for (const o of orders) {
    const k = classifyOrder(o.total);
    kinds[k] = (kinds[k] || 0) + 1;
  }
  return { count: orders.length, kinds, revenue: orders.reduce((a, o) => a + o.total, 0) };
}
