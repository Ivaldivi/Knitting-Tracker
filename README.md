# 🧶 Knit Log

A personal knitting tracker: timer with auto-stop, yarn, location, notes and photos per session. Syncs across devices and requires a login. One static page (`index.html`) hosted on GitHub Pages, with [Supabase](https://supabase.com) (free tier) for login, database and photo storage.

## Setup (about 10 minutes)

### 1. Create the Supabase project
1. Sign up at supabase.com and create a new project.
2. Open **SQL Editor → New query**, paste the contents of `supabase/schema.sql`, and click **Run**. This creates the tables, a private photo bucket, and security rules so each account only sees its own data.

### 2. Create your login, then lock the door
1. Go to **Authentication → Users → Add user → Create new user**. Enter your email and a strong password, and tick **Auto Confirm User**.
2. Go to **Authentication → Sign In / Providers** and turn **off** "Allow new users to sign up". Now nobody else can create an account, even if they find the site.

### 3. Connect the page
1. In Supabase, open **Project Settings → API** and copy the **Project URL** and the **anon / publishable key**.
2. In `index.html`, replace `YOUR_SUPABASE_URL` and `YOUR_SUPABASE_ANON_KEY` near the top of the script.

The anon key is meant to be public. The security rules in `schema.sql` are what protect your data, so never put the `service_role` key in this file.

### 4. Put it on GitHub and publish
1. Create a new repository and upload `index.html`, `README.md`, and the `supabase` folder (or use `git push`).
2. In the repo, go to **Settings → Pages**, choose **Deploy from a branch**, select `main` and `/ (root)`, and save.
3. After a minute your site is live at `https://<your-username>.github.io/<repo-name>/`. Sign in with the account from step 2 on each of your devices.

## Notes
- Open the site on your phone and use **Add to Home Screen** for an app-like icon.
- The running timer syncs between devices; when you return to a tab it refreshes to the latest data.
- Auto-stop ends the timer at your chosen limit (default 120 minutes) and marks the entry "Auto-stopped."
- Forgot your password? Reset it in the Supabase dashboard under **Authentication → Users**.
