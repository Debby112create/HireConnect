# HireConnect — Cloudflare Pages starter

A responsive job board starter for Cloudflare Pages + D1.

## What is included
- Public job board with search and job-type filters
- Job detail view and application form
- Applications saved to Cloudflare D1
- Simple admin page for posting and closing jobs
- Admin API protected by an `ADMIN_TOKEN` secret
- Responsive layout for phones and desktops

## Important
This is a starter project, not a live website yet. You must deploy it to your own Cloudflare account and create/configure the D1 database. The site does not include CV file uploads yet; those can be added with Cloudflare R2 after the first deployment.

## Deploy

1. Create a free Cloudflare account: https://dash.cloudflare.com/sign-up
2. In Cloudflare, open **Workers & Pages** → **Create** → **Pages** → **Connect to Git** (recommended), or upload the project using Direct Upload.
3. If using Git, upload this folder to a new GitHub repository, then connect that repository to Cloudflare Pages.
4. Set the build output directory to `public`. There is no build command.
5. Create a D1 database:
   - Cloudflare dashboard → **Storage & databases** → **D1 SQL Database** → **Create database**
   - Name it `hireconnect-db`
6. In the Pages project settings, add a D1 binding:
   - Variable name: `DB`
   - Select your `hireconnect-db` database
7. Run the SQL in `schema.sql` against the new D1 database using the D1 Console.
8. Add a secret in Pages → Settings → Variables and Secrets:
   - Name: `ADMIN_TOKEN`
   - Value: choose a long, private password/token (do not share it publicly)
9. Redeploy the project.

## Admin
Visit `/admin.html`, enter your `ADMIN_TOKEN`, and add or close job listings. Keep the token private.

## Custom domain
After deployment, open your Pages project → **Custom domains** → **Set up a domain**, then follow Cloudflare's DNS instructions. You must own the domain; domain registration is a separate cost.

## API routes
- `GET /api/jobs` — list published jobs
- `GET /api/jobs?id=123` — get one job
- `POST /api/apply` — submit an application
- `POST /api/admin/jobs` — create a job (requires `Authorization: Bearer <ADMIN_TOKEN>`)
- `PATCH /api/admin/jobs` — close a job (requires admin token)

## Before accepting real applications
Add a privacy policy, terms, spam protection/rate limiting, and a secure process for handling applicant data. Limit access to the D1 database and never publish the admin token. This starter collects contact details and application answers; it does not upload CV files.
