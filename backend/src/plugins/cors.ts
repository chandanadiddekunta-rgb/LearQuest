import cors from '@fastify/cors';
import type { FastifyInstance } from 'fastify';

const allowedOrigins = new Set([
  'http://localhost:3000',
  'http://127.0.0.1:3000',

  // Flutter Web / Chrome development servers.
  'http://localhost:5000',
  'http://127.0.0.1:5000',

  'http://localhost:5500',
  'http://127.0.0.1:5500',

  'http://localhost:6000',
  'http://127.0.0.1:6000',

  'http://localhost:61000',
  'http://127.0.0.1:61000',

  'http://localhost:65000',
  'http://127.0.0.1:65000',

  'http://localhost:65010',
  'http://127.0.0.1:65010',
]);

export async function registerCors(app: FastifyInstance): Promise<void> {
  await app.register(cors, {
    origin: (origin, callback) => {
      // Native Flutter/mobile clients do not send an Origin header.
      if (!origin) {
        callback(null, true);
        return;
      }

      if (allowedOrigins.has(origin)) {
        callback(null, true);
        return;
      }

      // Allow Flutter's local development ports.
      if (
        /^http:\/\/localhost:\d+$/.test(origin) ||
        /^http:\/\/127\.0\.0\.1:\d+$/.test(origin)
      ) {
        callback(null, true);
        return;
      }

      callback(new Error('Origin not allowed by CORS'), false);
    },
    credentials: true,
  });
}