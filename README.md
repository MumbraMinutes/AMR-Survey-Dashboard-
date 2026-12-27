# AMR Awareness Survey — release candidate

Mobile-first, anonymous AMR awareness survey for GitHub Pages, with nine language choices and a Supabase-backed administrator dashboard.

## Survey structure

- Demographics: `d1`–`d5` (5 required questions)
- Main questionnaire: `q1`–`q20` (20 required questions)
- The main questionnaire is one continuous list. It has **no subsections**, occupation-specific branches, or profession-based question groups. Every respondent sees the same 20 main questions in the same order.
- The wording and options are based on `Sample Questionaire.docx`. The main questionnaire numbering restarts at 1 after demographics.

## Files

- `index.html` — complete survey and admin interface
- `config.js` — public Supabase Project URL and Publishable Key placeholders
- `assets/amr-awareness-poster.png` — preserved survey poster
- `sql/supabase-migration.sql` — safe migration for the existing `public.amr_survey_responses` table

## Before publishing

**Important:** the URL you pasted included `/rest/v1/`, which is the REST endpoint, not the Project URL expected by the Supabase client. The configuration has been normalized to the base Project URL.

1. `config.js` is prefilled with the Project URL and Publishable Key you supplied. The Project URL is the base URL `https://htwryzmgpyvvhlisgfwk.supabase.co` (without `/rest/v1/`). Use only the Publishable Key in browser code. Never use a service-role or secret key in this project.
2. In Supabase SQL Editor, review and run `sql/supabase-migration.sql`. It adds an idempotency key to the existing response table, preserves existing rows, permits validated anonymous inserts, and restricts response reads to authenticated administrators with `app_metadata.role = amr_admin`.
3. Create the admin account in Supabase Authentication. Disable public sign-ups if they are not required. Then run the final SQL statement shown at the bottom of the migration, replacing `ADMIN_EMAIL_HERE` with the exact admin email. Do not grant the role through editable `user_metadata`.
4. Set GitHub Pages to deploy from the repository root on the `main` branch. Keep `index.html`, `config.js`, and the `assets` folder at the root.
5. Test one full response in each language, confirm it appears in `public.amr_survey_responses`, then sign in to the admin dashboard and verify charts and CSV export.

## Privacy and data behavior

- The survey asks for no name, phone number, or email.
- Consent is required before the survey begins; all 25 questions are required.
- The success screen appears only after Supabase confirms the insert.
- Draft answers are saved locally in this browser to support resuming. Do not use a shared/public device if you do not want a local draft retained. Clearing browser site data removes that local draft.
- The dashboard uses Supabase Auth and RLS. A local PIN is not used as a security boundary.
- Public users can insert valid survey responses but cannot read, update, or delete responses.

## Language note

The interface, questions, and answer options are translated into English, Hindi, Marathi, Bengali, Gujarati, Malayalam, Tamil, Telugu, and Kannada. These are draft translations and should be checked by fluent speakers before a formal public launch.

## Important attribution

This is an independent student-led initiative by students of Bombay Institute of Pharmacy & Research. It does not represent an official institutional survey or statement.
