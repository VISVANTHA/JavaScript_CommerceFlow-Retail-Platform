import Fastify from 'fastify';
import { orderStats, classifyOrder } from './orders.js';

const app = Fastify({ logger: true });
const state = { orders: [{ id: 1, total: 42 }, { id: 2, total: 999 }] };

app.get('/health', async () => ({ status: 'ok' }));
app.get('/api/orders/stats', async () => orderStats(state.orders));
app.post('/api/orders', async (req) => {
  const total = Number(req.body?.total || 0);
  const order = { id: state.orders.length + 1, total, tier: classifyOrder(total) };
  state.orders.push(order);
  return order;
});

const port = Number(process.env.PORT || 3000);
if (import.meta.url === `file://${process.argv[1]?.replace(/\\/g, '/')}` || process.argv[1]?.endsWith('server.js')) {
  app.listen({ port, host: '127.0.0.1' });
}
export default app;
