# Name Manager — quick setup

A single HTML file, no install, no build step. Open it in a browser and it
saves everything to a real database (Supabase's free tier is plenty).

## Setup (5 minutes)

1. Go to [supabase.com](https://supabase.com) and create a free account + a new project (if you don't already have one).
2. Open **SQL Editor** in your project, paste in the contents of `setup.sql`, and run it. This creates the `names` table.
3. Open **Project Settings → API** and copy:
   - **Project URL**
   - **anon public** key
4. Open `name-manager.html` in any browser (double-click it, or drag it into a browser tab — no server needed).
5. Paste the URL and key into the setup screen and click **Connect**. It remembers them for next time (saved in that browser only).

## Using it

- **Add**: type a name (and optional note) at the top, click Add.
- **Edit**: click Edit on any row, change the text, click Save.
- **Delete**: click Delete, confirm — it's permanent.
- Everything saves to your Supabase database immediately — refresh the page or come back tomorrow and it's all still there.

## Important to know

- There's **no login screen**. Anyone who has your Supabase URL and anon key can read and write this table. That's fine for a private tool only you use, but:
  - Don't post the URL/key publicly or commit them to a public GitHub repo
  - If you want real password protection, tell me and I'll add a login step
- This is a completely separate, simple database — it does **not** connect to the Dgroup Finder app's `leaders` table or any other data from that project. It's its own standalone tool with its own `names` table.
- Want it live on the internet at a real URL instead of just opening the file locally? I can help you host it (e.g., a free static host) — just ask.
