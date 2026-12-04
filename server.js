// One-click Node entry (Hostinger "Web App" / any Node host / VPS).
// Starts the PREBUILT WhatsApp API (artifacts/api-server/dist/index.mjs), which
// also serves the prebuilt panel (artifacts/support-connect/dist/public) on the
// same PORT. Builds are committed to git because Hostinger's build sandbox
// cannot run esbuild/vite native binaries — so `npm install` + `npm start` is
// all a host needs. Works on the free *.hostingersite.com domain too.
//
// Required env (set in the hosting panel, or a .env file next to this file):
//   DATABASE_URL     postgres://user:pass@host:port/db
//   SESSION_SECRET   any long random string
//   ADMIN_USERNAME / ADMIN_PASSWORD   panel login
const fs = require("fs");
const path = require("path");

const envFile = path.join(__dirname, ".env");
if (fs.existsSync(envFile)) {
  for (const line of fs.readFileSync(envFile, "utf8").split(/\r?\n/)) {
    const m = line.match(/^\s*([A-Za-z_][A-Za-z0-9_]*)\s*=\s*(.*)\s*$/);
    if (!m || m[1] === "PORT") continue; // PORT always comes from the host
    if (process.env[m[1]] === undefined) process.env[m[1]] = m[2].replace(/^["']|["']$/g, "");
  }
}
process.env.NODE_ENV = process.env.NODE_ENV || "production";
process.env.PORT = process.env.PORT || "3000";
process.chdir(__dirname);

if (!process.env.DATABASE_URL) {
  console.error("\n[setup] DATABASE_URL is not set. Add it in the hosting panel (Environment variables) or in .env\n");
  process.exit(1);
}
if (!process.env.SESSION_SECRET) {
  process.env.SESSION_SECRET = require("crypto").createHash("sha256").update(process.env.DATABASE_URL).digest("hex");
  console.warn("[setup] SESSION_SECRET not set — derived one from DATABASE_URL. Set your own for production.");
}

import(path.join(__dirname, "artifacts", "api-server", "dist", "index.mjs")).catch((err) => {
  console.error("Failed to start WhatsApp API:", err);
  process.exit(1);
});
