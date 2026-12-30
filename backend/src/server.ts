import Fastify from 'fastify';
import { buildApp } from './app-builder.js';
import { env } from './config/env.js';

const app = await buildApp(
  Fastify({
    logger: {
      level: env.NODE_ENV === 'production' ? 'info' : 'debug',
    },
    bodyLimit: 1024 * 1024,
  }),
);

try {
  await app.listen({
    port: env.PORT,
    host: env.HOST,
  });
} catch (error) {
  app.log.error(error);
  process.exit(1);
}