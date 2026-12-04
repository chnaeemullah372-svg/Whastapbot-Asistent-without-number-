# One-click deploy (Hostinger Web App / any Node host)

Everything is **prebuilt and committed** (API bundle + website), so the host only
runs plain npm — no pnpm, no esbuild/vite, no native build tools.

| Hostinger setting | Value |
|---|---|
| Framework / type | Node.js (Express / Other) |
| Node version | 22 (20 also works) |
| Install / build command | `npm install` / `npm run build` (just verifies the prebuilt files) |
| Start command | `npm start` (entry file: `server.js`) |
| Domain | the free `*.hostingersite.com` preview domain works — no custom domain needed |

## Environment variables (hPanel → Web App → Environment variables)

| Name | Example |
|---|---|
| `DATABASE_URL` | `postgres://user:pass@host:5432/dbname` (PostgreSQL) |
| `SESSION_SECRET` | any long random string |
| `ADMIN_USERNAME` / `ADMIN_PASSWORD` | admin panel login |

Fresh, empty database? Load the tables once: `psql "$DATABASE_URL" -f db/schema.sql`

## Developers
Change code → `pnpm install && pnpm run build:full` → commit the updated
`artifacts/*/dist` folders → push. The host picks up the new prebuilt files.
