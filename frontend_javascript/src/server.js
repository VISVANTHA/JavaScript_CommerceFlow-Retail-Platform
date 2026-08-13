import http from 'node:http';
import { fetchOrderStats, renderStorefront } from './storefront.js';

const API = process.env.ORDERS_API || 'http://127.0.0.1:3000';

const server = http.createServer(async (req, res) => {
  if (req.url === '/health') {
    res.writeHead(200, { 'Content-Type': 'application/json' });
    res.end(JSON.stringify({ status: 'ok' }));
    return;
  }
  try {
    const stats = await fetchOrderStats(API);
    const html = renderStorefront(stats);
    res.writeHead(200, { 'Content-Type': 'text/html' });
    res.end(html);
  } catch (err) {
    res.writeHead(502, { 'Content-Type': 'text/plain' });
    res.end('backend unavailable: ' + err.message);
  }
});

const port = Number(process.env.PORT || 5173);
server.listen(port, '127.0.0.1', () => console.log('storefront on', port));
