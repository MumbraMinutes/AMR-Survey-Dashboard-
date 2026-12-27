# AMR Awareness Survey — release candidate

Mobile-first, anonymous AMR awareness survey for GitHub Pages, with nine language choices (English, Bengali, Hindi, Marathi, Gujarati, Malayalam, Tamil, Telugu, Kannada) and a Supabase-backed administrator dashboard.

## Survey structure

- Demographics: `d1`–`d4` required (age, gender, occupation, and one free-text residential location field)
- Main questionnaire: `q1`–`q20` (20 required questions)
- The main questionnaire is one continuous list. It has **no subsections**, occupation-specific branches, or profession-based question groups. Every respondent sees the same 20 main questions in the same order.
- The wording and options are based on `Sample Questionaire.docx`. The main questionnaire numbering restarts at 1 after demographics.

## Files

- `index.html` — complete survey and admin interface
- `config.js` — contains the Project URL and Publishable Key supplied for this release
- `assets/amr-awareness-poster.png` — preserved survey poster
- `sql/supabase-migration.sql` — safe migration for the existing `public.amr_survey_responses` table

## Before publishing

**Important:** `config.js` is preconfigured using the Project URL and Publishable Key supplied for this release. The URL is normalized to the project base URL (without `/rest/v1/`). Verify the key against the Supabase dashboard before publishing. Never use a service-role or secret key in this project.

1. Verify `config.js` matches the intended Supabase project and Publishable Key.
2. In Supabase SQL Editor, review and run `sql/supabase-migration.sql`. It adds an idempotency key to the existing response table, preserves existing rows, requires non-empty `d1`–`d4` and `q1`–`q20`, permits validated anonymous inserts, and restricts response reads to authenticated administrators with `app_metadata.role = amr_admin`.
3. Confirm the designated admin account exists in Supabase Authentication. Disable public sign-ups if they are not required. Then run the final SQL statement shown at the bottom of the migration, replacing `ADMIN_EMAIL_HERE` with the exact admin email. Do not grant the role through editable `user_metadata`.
4. Set GitHub Pages to deploy from the repository root on the `main` branch. Keep `index.html`, `config.js`, and the `assets` folder at the root.
5. Test a complete submission with a location, confirm it appears in `public.amr_survey_responses`, then sign in to the admin dashboard and verify charts, CSV export, and JSON snapshot export. Also confirm that a blank location is blocked and anonymous reads are denied.

## Privacy and data behavior

- The survey asks for no name, phone number, or email.
- Consent is required before the survey begins; the 20 main questions plus age, gender, occupation, and residential location are required (24 required answers total). Location is one free-text field, for example `Mumbra, Thane, Maharashtra`; do not enter a house number or exact address.
- The success screen appears only after Supabase confirms the insert. A duplicate idempotency key is treated as a previously successful retry.
- Draft answers are saved locally in this browser to support resuming. Do not use a shared/public device if you do not want a local draft retained. Clearing browser site data removes that local draft.
- The dashboard uses Supabase Auth and RLS. A local PIN is not used as a security boundary.
- Public users can insert valid survey responses but cannot read, update, or delete responses.

## Demographics and analytics

- Age group, gender, occupation, and residential location are required. Residential location is one free-text field; do not enter a house number or exact address.
- The dashboard includes language/date/location summaries and response distributions for demographics and all 20 survey questions. CSV and JSON snapshot exports are available. Historical rows using the earlier d1-d5 layout are mapped for display without changing stored data.
- The dashboard is protected by Supabase Auth and the `app_metadata.role = amr_admin` claim. The public survey has no prominent Admin button; administrator access is discreetly available in the footer.

## Language note

The interface, questions, and answer options are translated into English, Hindi, Marathi, Bengali, Gujarati, Malayalam, Tamil, Telugu, and Kannada. These are draft translations and should be checked by fluent speakers before a formal public launch.

## Important attribution

This is an independent student-led initiative by students of Bombay Institute of Pharmacy & Research. It does not represent an official institutional survey or statement.

## Team profile links
- Amir Hamja: LinkedIn profile is linked on the Thank You page.
- Mr. Omkar M. Pendse: LinkedIn profile is linked on the Thank You page.
- Shivam Dhramveer Chhijlana: add his profile URL in `index.html` by searching for `ADD SHIVAM LINKEDIN URL HERE` and replacing the following placeholder `<span>` with an anchor element.
