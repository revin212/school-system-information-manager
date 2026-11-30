# Deploy School Information Manager (1-App cPanel Bundle + MySQL)

This bundles **Vite Web** (`apps/web/`) and **Express 5 + Better-Auth API** (`apps/api/`) into **1 single cPanel Node.js App** connected to **cPanel MySQL** (branch `feat/mysql-cpanel`).

## 1) Prepare cPanel MySQL Database
1. In **cPanel → Manage My Databases**, create a MySQL database and user (grant **All Privileges**).
2. Open **cPanel → phpMyAdmin**, select the new database, open the **SQL** tab, and paste/import [mysql-init-and-seed.sql](./mysql-init-and-seed.sql) to create all tables and seed data (demo users: `admin@sim.local`, `tu@sim.local`, `guru@sim.local`, `kepsek@sim.local` with password `password1234`).

## 2) Build the Single cPanel Bundle Locally
From the repo root (`school-information-manager/`):
```bash
node scripts/prepare-cpanel.mjs
```
This builds `apps/web` (`VITE_API_BASE_URL=/`, `VITE_USE_MOCK=false`) and `apps/api` (`tsc`), and outputs `cpanel-bundle/` with `dist/index.js`, `public/`, `package.json`.

## 3) Zip & Upload to cPanel
1. Re-run `node scripts/prepare-cpanel.mjs` if you tested locally inside `cpanel-bundle/` so local `.env` and `node_modules/` are excluded, then zip the **contents** of `cpanel-bundle/` (`dist/`, `public/`, `drizzle/`, `package.json`, `package-lock.json` at the zip root).
2. In **cPanel → Setup Node.js App → Create Application**:
   - **Node.js version**: `20.x` (or `22.x`)
   - **Application mode**: `Production`
   - **Application root**: e.g. `sim-app`
   - **Application URL**: e.g. `sim.revindennis.cloud`
   - **Application startup file**: `dist/index.js`
3. Upload & extract the zip into `sim-app/` via **File Manager**.
4. In **Setup Node.js App**, click **Run NPM Install** (or `npm ci --omit=dev`).
5. Add **Environment Variables** (all required by `apps/api/src/env.ts`):
   - `DATABASE_URL` = `mysql://CPANEL_DB_USER:CPANEL_DB_PASS@localhost:3306/CPANEL_DB_NAME` *(URL-encode special characters in `CPANEL_DB_PASS` such as `@`, `#`, `:`, `/`, `%`)*
   - `BETTER_AUTH_SECRET` = strong random secret (minimum 32 characters)
   - `BETTER_AUTH_URL` = `https://sim.revindennis.cloud` *(must include `https://`, no trailing slash)*
   - `CORS_ORIGIN` = `https://sim.revindennis.cloud` *(must match the browser origin, no trailing slash)*
   - Optional (defaults work out of the box on cPanel): `DB_SSL=false`, `API_PORT` (defaults to `PORT` or `8000`), `FRONTEND_DIST_DIR` (defaults to `public`).
6. Click **Save** and **Restart**.


## 4) Domain & DNS Migration (VPS → Jagoan Hosting cPanel)

Follow these steps to point `sim.revindennis.cloud` from your old VPS to Jagoan Hosting:

1. **Create the Subdomain in cPanel First (Zero-Downtime Prep)**
   - **Do not change DNS yet** while setting up cPanel so your old VPS stays live.
   - Open **cPanel → Domains** (or **Subdomains**) and create `sim.revindennis.cloud` *before* creating the app in **Setup Node.js App** so it appears in the **Application URL** dropdown. Deploy and start the app first.
   - *(Since frontend and backend are bundled in 1 cPanel app, you no longer need a separate `sim-api.revindennis.cloud` subdomain.)*
   - Ensure `BETTER_AUTH_URL=https://sim.revindennis.cloud` and `CORS_ORIGIN=https://sim.revindennis.cloud` are set in **Setup Node.js App → Environment Variables**.

2. **Test on Your Laptop Before Switching DNS (Optional, Recommended)**
   - Copy your new **Shared IP Address** from **cPanel → General Information** (right sidebar).
   - Open Notepad as **Administrator** and temporarily add this line to `C:\Windows\System32\drivers\etc\hosts`:
     ```text
     <NEW_CPANEL_IP> sim.revindennis.cloud
     ```
   - Verify the site loads on cPanel (ignoring any temporary SSL warning until AutoSSL runs after DNS cutover), then **remove that line** from `hosts`.

3. **Switch DNS to Jagoan Hosting**
   - **Option A — External DNS (Cloudflare / Domain Registrar DNS):**
     1. Copy your new **Shared IP Address** from **cPanel → General Information** (right sidebar).
     2. Update the `A` record for `sim` (`sim.revindennis.cloud`) from the old **VPS IP** to the new **Jagoan Hosting Shared IP**.
     3. If using Cloudflare proxy, set **SSL/TLS** to **Full** (or **Full (strict)** after AutoSSL completes).
   - **Option B — Jagoan Hosting Nameservers:**
     1. If your main domain's nameservers already point to Jagoan Hosting, creating the subdomain in cPanel automatically adds the `A` record in **Zone Editor**.

4. **Issue Free SSL (AutoSSL) & Retire Old VPS**
   - Go to **cPanel → Security → SSL/TLS Status**, select `sim.revindennis.cloud`, and click **Run AutoSSL**.
   - Verify `https://sim.revindennis.cloud` loads and login/Better-Auth works, wait ~24 hours for full DNS propagation, then shut down your old VPS.
