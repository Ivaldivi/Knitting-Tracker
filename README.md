# 🧶 Knit Log

A personal knitting tracker: timer with auto-stop, yarn, location, notes and photos per session. Syncs across devices and requires a login. Static pages on GitHub Pages, with [Supabase](https://supabase.com) for login, database and photo storage.

## Setup

1. Run `schema.sql` once in the Supabase SQL Editor (tables, storage bucket, RLS). If the database already exists, run only the small patch scripts you still need: `fix-grants.sql` (permission denied on login), `add-project-yarn-fields.sql` (pattern size, yarn color, lot #), `add-project-pattern-pdf.sql` (pattern PDF per project).
2. Create your user under **Authentication → Users**, then disable **Allow new users to sign up**.
3. Edit **`config.js`**: set `SUPABASE_URL` to the **Project URL** (`https://<ref>.supabase.co` only) and `SUPABASE_ANON_KEY` (publishable key) from **Project Settings → API**.  
   **Common auth error:** pasting the Data API URL that ends in `/rest/v1/` makes sign-in fail with *Invalid path specified in request URL* — use the project URL without any path.
4. Deploy `index.html`, `login.html`, `theme.css`, `config.js`, and `README.md` to GitHub Pages. Visiting the app sends you to `login.html` first; timer, log, and projects load only after sign-in.

## Notes: 
- Open the site on your phone and use **Add to Home Screen** for an app-like icon.
- The running timer syncs between devices; when you return to a tab it refreshes to the latest data.
- Auto-stop ends the timer at your chosen limit (default 120 minutes) and marks the entry "Auto-stopped."
- Forgot your password? Reset it in the Supabase dashboard under **Authentication → Users**.


## Future Improvements: 
- Knitting metrics dashboard
    - Time spent per project
    - Time spent knitting at each location
    - Yearly/monthly/weekly knitting trends
    - Year in photos review