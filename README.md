# walk with Zoey

A garden-style interactive personal website built as a single static page.

## Preview

Served with GitHub Pages from the root of this repository:

- Entry page: `index.html`
- Images, audio, scripts and the note-wall config: `assets/`
- `.nojekyll` disables Jekyll so files are served verbatim.

## Features

- Reveal intro, cursor-following lantern glow
- Six clickable swaying flowers
- Four-act discrete transitions: cover → life → pink ribbons / work → leave a note
- Photo polaroids, ribbon curtain, works gallery, background music toggle
- Sticky-note guestbook stored in Supabase (works on any domain, including GitHub Pages)

## Note wall setup (Supabase)

1. Create a free project at <https://supabase.com> (no credit card needed for the free tier).
2. Open **SQL Editor → New query**, paste the whole of [`supabase/schema.sql`](supabase/schema.sql) and press **Run**.
   This creates `public.notes (id, nickname, message, created_at)`, turns on row level security
   with select + insert only for `anon`, and seeds the two welcome notes.
3. Open **Project Settings → API** and copy:
   - **Project URL** (looks like `https://xxxxxxxxxxxx.supabase.co`)
   - **anon / public** key (a long `eyJ...` string)
4. Paste both into [`assets/note-config.js`](assets/note-config.js):

   ```js
   window.ZOEY_NOTE_DB = {
     url: 'https://xxxxxxxxxxxx.supabase.co',
     anonKey: 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...'
   };
   ```

5. Commit / push. The anon key is meant to be public; row level security is what protects the table.

### How the wall behaves

- On entering “leave a note”, notes are loaded with `select id,nickname,message,created_at` ordered newest first.
- Submitting inserts `{ nickname, message }` with `Prefer: return=representation`, so only a row the
  database actually stored shows up as a new sticky; failures show an explicit error and keep the text.
- If loading fails (offline, wrong key, RLS misconfigured) the wall shows the reason plus a **try again** button — never fake notes.
- Rate limit: max 3 notes per visitor per minute, max 200 characters, ad links / phone numbers / rude words blocked client-side and again by the RLS `with check` clause.
- Removing a note is done in the Supabase dashboard (**Table editor → notes → delete row**); visitors have no update/delete permission.

## Local preview

```bash
python -m http.server 8000
```

Then open `http://localhost:8000/`.
