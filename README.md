# On-call calendar

A shared monthly calendar for call duty rosters. No login needed:

- Tap **Add roster**, type your name and the days you're on call (for example `2, 5, 9, 14-16`).
- Your days are marked on the calendar in your own colour. Several people can be on the same day.
- Tap a day to see everyone on call that day. Tap a name to show only that person's days.
- Anyone can **Edit** or **Delete** any roster. A delete can be undone for a few seconds.
- Everyone's screen updates live when someone changes a roster.

Without a database the page runs in preview mode and saves only in your own browser.

## Setup (about 10 minutes, no coding)

### 1. Create the database (Supabase)
1. Sign in at supabase.com and click **New project**. Pick any name and password, then wait for it to finish.
2. In the left menu open **SQL Editor** → **New query**.
3. Open `supabase/schema.sql` from this repository, copy everything, paste it in, and click **Run**. You should see "Success".
4. Open **Project Settings** → **API** (or **Data API** / **API Keys**). Copy the **Project URL** and the **anon public** key.

### 2. Connect the site to the database
1. On GitHub, open `config.js` in this repository and click the pencil (edit) icon.
2. Paste the Project URL between the first pair of quotes and the anon key between the second, then click **Commit changes**.

The anon key is meant to be public, so it's fine in this file.

### 3. Put it online (Vercel)
1. Sign in at vercel.com with GitHub and click **Add New → Project**.
2. Choose this repository and click **Deploy**. You don't need to change any settings.
3. Vercel gives you a link like `your-project.vercel.app`. Share it with your team.

From now on, every change saved to the `main` branch on GitHub goes live automatically.

## Files
- `index.html`: the whole app (design and logic)
- `config.js`: your Supabase details
- `supabase/schema.sql`: the database table and access rules
