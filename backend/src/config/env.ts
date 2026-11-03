import 'dotenv/config';
import { z } from 'zod';

const schema = z.object({
  PORT: z.coerce.number().int().positive().default(3000), HOST: z.string().default('0.0.0.0'),
  NODE_ENV: z.enum(['development', 'test', 'production']).default('development'),
  DATABASE_URL: z.string().url(), JWT_SECRET: z.string().min(32), JWT_EXPIRES_IN: z.string().default('7d'),
  CORS_ORIGINS: z.string().default('http://localhost:65010,http://127.0.0.1:65010'),
  AI_API_KEY: z.string().optional(), AI_MODEL: z.string().default('gpt-4o-mini'), AI_BASE_URL: z.string().url().default('https://api.openai.com/v1'),
});
const parsed = schema.safeParse(process.env);
if (!parsed.success) throw new Error(`Invalid environment configuration: ${parsed.error.issues.map((i) => i.path.join('.')).join(', ')}`);
export const env = { ...parsed.data, corsOrigins: parsed.data.CORS_ORIGINS.split(',').map((x) => x.trim()).filter(Boolean) };
