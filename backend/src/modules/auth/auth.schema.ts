import { z } from 'zod';
export const registerSchema = z.object({ email: z.string().email().max(254).transform((x) => x.toLowerCase()), password: z.string().min(8).max(72), displayName: z.string().trim().min(1).max(80).optional() });
export const loginSchema = registerSchema.pick({ email: true, password: true });
