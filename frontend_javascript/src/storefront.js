export async function fetchOrderStats(apiBase) {
  const r = await fetch(`${apiBase}/api/orders/stats`);
  if (!r.ok) throw new Error('status ' + r.status);
  return r.json();
}

export function renderStorefront(stats) {
  const kinds = Object.entries(stats.kinds || {})
    .map(([k, v]) => `<li>${k}: ${v}</li>`)
    .join('');
  return `<!doctype html><html><body>
    <h1>CommerceFlow Storefront</h1>
    <p>Orders: ${stats.count}</p>
    <p>Revenue: ${stats.revenue}</p>
    <ul>${kinds}</ul>
  </body></html>`;
}

export function renderStorefrontCopy(stats) {
  const kinds = Object.entries(stats.kinds || {})
    .map(([k, v]) => `<li>${k}: ${v}</li>`)
    .join('');
  return `<!doctype html><html><body>
    <h1>CommerceFlow Storefront</h1>
    <p>Orders: ${stats.count}</p>
    <p>Revenue: ${stats.revenue}</p>
    <ul>${kinds}</ul>
  </body></html>`;
}
