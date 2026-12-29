import Fastify from 'fastify';
import rateLimit from '@fastify/rate-limit';

import prismaPlugin from './plugins/prisma.js';
import authPlugin from './plugins/auth.js';
import { registerCors } from './plugins/cors.js';
import { registerErrorHandler } from './middleware/error-handler.js';

import { authRoutes } from './modules/auth/auth.routes.js';
import { curriculumRoutes } from './modules/curriculum/curriculum.routes.js';
import { progressRoutes } from './modules/progress/progress.routes.js';
import { gamesRoutes } from './modules/games/games.routes.js';
import { quizRoutes } from './modules/quizzes/quizzes.routes.js';
import { rewardsRoutes } from './modules/rewards/rewards.routes.js';
import { aiTutorRoutes } from './modules/ai-tutor/ai-tutor.routes.js';

export async function buildApp() {
  const app = Fastify({
    logger: {
      level: process.env.NODE_ENV === 'production' ? 'info' : 'debug',
    },
    bodyLimit: 1024 * 1024,
  });

  registerErrorHandler(app);

  await registerCors(app);

  await app.register(rateLimit, {
    global: false,
  });

  await app.register(prismaPlugin);

  await app.register(authPlugin);

  // Browser-friendly server root endpoint.
  app.get('/', async () => ({
    service: 'LearnQuest API',
    status: 'ok',
    health: '/health',
    api: '/api/v1',
  }));

  // Public server health endpoint.
  app.get('/health', async () => ({
    status: 'ok',
  }));

  // Public database health endpoint.
  app.get('/health/database', async () => {
    await app.prisma.$queryRaw`SELECT 1`;

    return {
      status: 'ok',
      database: 'ok',
    };
  });

  // Versioned API.
  await app.register(
    async (api) => {
      // Versioned API health endpoint.
      api.get('/health', async () => ({
        status: 'ok',
      }));

      await api.register(authRoutes, {
        prefix: '/auth',
      });

      await api.register(curriculumRoutes);
      await api.register(progressRoutes);
      await api.register(gamesRoutes);
      await api.register(quizRoutes);
      await api.register(rewardsRoutes);
      await api.register(aiTutorRoutes);
    },
    {
      prefix: '/api/v1',
    },
  );

  return app;
}
