import fp from 'fastify-plugin';
import jwt from '@fastify/jwt';
import { env } from '../config/env.js';
import { AppError } from '../utils/errors.js';
declare module '@fastify/jwt' { interface FastifyJWT { payload: { sub: string; email: string }; user: { sub: string; email: string } } }
export default fp(async (app) => { await app.register(jwt, { secret: env.JWT_SECRET, sign: { expiresIn: env.JWT_EXPIRES_IN } }); app.decorate('authenticate', async (request: import('fastify').FastifyRequest) => { try { await request.jwtVerify(); } catch { throw new AppError(401, 'Authentication required', 'UNAUTHORIZED'); } }); });
declare module 'fastify' { interface FastifyInstance { authenticate: (request: import('fastify').FastifyRequest) => Promise<void> } }
