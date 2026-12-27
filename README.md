# AMR Awareness Survey — GitHub Pages + Supabase

## Files
- `index.html` — original survey with Supabase background submission and cloud admin analytics added.
- `supabase-schema.sql` — database table and row-level security policies.

## 1. Set up Supabase
1. Open your Supabase project: `https://supabase.com/dashboard/project/htwryzmgpyvvhlisgfwk`.
2. Open **SQL Editor**, paste `supabase-schema.sql`, and run it.
3. In **Authentication → Users**, create the admin user with an email and password. Disable public sign-ups in Authentication settings.
4. In **Authentication → Users**, open the admin user and set the user's `app_metadata` to include `{ "role": "amr_admin" }`. This must be trusted app metadata, not user-editable user metadata. If your dashboard does not expose app metadata editing, use the Supabase Auth Admin API from a trusted server-side environment; never put a service-role key in this website.
5. Confirm Row Level Security is enabled on `public.amr_responses` and test that an anonymous browser can insert but cannot select rows.

## 2. Publish on GitHub Pages
1. Download/extract this project folder.
2. Upload `index.html` and `supabase-schema.sql` (and this README) to the root of your repository.
3. Commit changes to the branch/folder configured in **Settings → Pages**.
4. Wait for the GitHub Pages deployment, then open the published URL.

## Data behaviour
- Every completed survey is saved to the existing browser LocalStorage key `bipr_amr_responses_v1` first.
- The same response is then sent to Supabase in the background.
- A failed cloud insert does not erase the local backup. This build does not yet automatically retry queued offline submissions; export local data from the existing local admin dashboard as a backup.
- The existing local admin PIN is a browser-only convenience, not secure cloud authentication. Cloud response access uses Supabase Auth and the `app_metadata.role = amr_admin` claim.
- The publishable key is intentionally in the frontend. Never add a service-role key or database password to GitHub.

## Important language note
The master source includes UI translations for all nine languages, but its question and answer-option translations are complete only for Hindi and Marathi. Bengali and the other five languages can still be selected, but untranslated question/option text falls back to English. Complete reviewed translations are still needed before describing the survey as fully translated in all nine languages.
