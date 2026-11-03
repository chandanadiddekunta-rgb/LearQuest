# LearnQuest backend

Independent Fastify/PostgreSQL backend for the existing Flutter Web app. It does not connect to, modify, or require changes in Flutter at runtime.

## Requirements

Node.js 20+ and PostgreSQL 15+ are required. Create a database and user, for example:

```sql
CREATE USER learnquest WITH PASSWORD 'change-me';
CREATE DATABASE learnquest OWNER learnquest;
```

## Install and run

```powershell
cd C:\csp project\backend
Copy-Item .env.example .env
npm install
npm run prisma:generate
npm run prisma:migrate -- --name init
npm run prisma:seed
npm run dev
```

`npm run build` builds production JavaScript into `dist`; `npm run start` runs it. Use `npm run test` for unit tests and `npm run lint` for strict TypeScript checking.

Set `DATABASE_URL` in `.env` to match PostgreSQL. Generate a long random `JWT_SECRET` before any non-local deployment. The checked-in local `.env` only contains development placeholders and is ignored by git.

## Endpoints

| Method | Path | Authentication |
| --- | --- | --- |
| GET | `/health`, `/health/database` | no |
| POST | `/api/v1/auth/register`, `/api/v1/auth/login` | no |
| GET | `/api/v1/auth/me` | bearer token |
| GET | `/api/v1/subjects`, `/api/v1/subjects/:subjectId`, `/api/v1/subjects/:subjectId/units`, `/api/v1/units/:unitId/topics` | no |
| GET/POST/PATCH | `/api/v1/progress`, `/api/v1/progress/:id` | bearer token |
| GET | `/api/v1/simulations`, `/api/v1/games/progress` | second route requires bearer token |
| GET | `/api/v1/rewards` | bearer token |
| GET/POST | `/api/v1/simulations/:simulationId/quiz`, `/api/v1/simulations/:simulationId/quiz/submit` | bearer token |
| POST | `/api/v1/ai-tutor/chat` | bearer token |

Register example:

```json
POST /api/v1/auth/register
{"email":"student@example.com","password":"safe-password","displayName":"Student"}
```

The response contains `{ "user": { "id", "email", "displayName", "createdAt" }, "accessToken" }`; password hashes are never returned. Send later requests with `Authorization: Bearer <accessToken>`.

Quiz submissions contain an answer for every question, e.g. `{"answers":[{"questionId":"uuid","selectedOption":0}]}`. The server fetches correct answers and calculates scores, XP, stars, badges, best score, and transactions in a database transaction. It does not accept XP, score, or badge values from Flutter.

## AI Tutor

Set `AI_API_KEY` only in backend `.env`; it is never returned. `AI_MODEL` and `AI_BASE_URL` are configurable. If no key is configured, the protected chat endpoint returns a controlled `503 AI_NOT_CONFIGURED` response.

## CORS and Flutter integration later

The default `CORS_ORIGINS` permits `http://localhost:65010` and `http://127.0.0.1:65010`. Flutter web dev ports may change: add the new origin as a comma-separated value in `.env`, then restart the backend. Future Flutter integration should use `http://localhost:3000/api/v1`; no frontend integration has been added here.

## Troubleshooting

If Prisma cannot connect, verify PostgreSQL is running, the database exists, and `DATABASE_URL` has the correct credentials. Run `npm run prisma:generate` after dependency installation or schema changes. The seed derives subject/unit/topic data from the audited sibling `../frontend/lib/data/curriculum_data.dart`, deliberately preserving the frontend’s IDs and ordering; run it from `backend` inside this project layout.
