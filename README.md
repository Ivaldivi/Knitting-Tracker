# 🧶 Knit Log

A personal knitting tracker: timer with auto-stop, yarn, location, notes and photos per session. Syncs across devices and requires a login. One static page (`index.html`) hosted on GitHub Pages, with [Supabase](https://supabase.com) for login, database and photo storage.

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