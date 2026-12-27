-- AMR Awareness Survey: safe migration for the existing public.amr_survey_responses table.
-- Run in Supabase SQL Editor. This does NOT recreate or delete the response table.

begin;

alter table public.amr_survey_responses enable row level security;

-- Stable idempotency key. Existing rows are retained and receive a generated key.
alter table public.amr_survey_responses
  add column if not exists submission_id uuid;

update public.amr_survey_responses
set submission_id = gen_random_uuid()
where submission_id is null;

alter table public.amr_survey_responses
  alter column submission_id set default gen_random_uuid(),
  alter column submission_id set not null;

create unique index if not exists amr_survey_responses_submission_id_uidx
  on public.amr_survey_responses (submission_id);

-- Remove policies that could expose or mutate responses. Keep INSERT policies to replace them cleanly.
do $$
declare p record;
begin
  for p in
    select policyname
    from pg_policies
    where schemaname = 'public'
      and tablename = 'amr_survey_responses'
      and cmd in ('SELECT', 'UPDATE', 'DELETE', 'ALL')
  loop
    execute format('drop policy if exists %I on public.amr_survey_responses', p.policyname);
  end loop;
end $$;

-- Replace all existing INSERT policies with one strict anonymous submission policy.
do $$
declare p record;
begin
  for p in
    select policyname
    from pg_policies
    where schemaname = 'public'
      and tablename = 'amr_survey_responses'
      and cmd = 'INSERT'
  loop
    execute format('drop policy if exists %I on public.amr_survey_responses', p.policyname);
  end loop;
end $$;

create policy "AMR public anonymous submissions"
on public.amr_survey_responses
for insert
to anon, authenticated
with check (
  consent_given is true
  and submission_id is not null
  and language in ('en','hi','mr','bn','gu','ml','ta','te','kn')
  and response_data is not null
  and jsonb_typeof(response_data) = 'object'
  and response_data ?& array[
    'd1','d2','d3','d4',
    'q1','q2','q3','q4','q5','q6','q7','q8','q9','q10',
    'q11','q12','q13','q14','q15','q16','q17','q18','q19','q20'
  ]
  and not exists (
    select 1
    from unnest(array[
      'd1','d2','d3','d4',
      'q1','q2','q3','q4','q5','q6','q7','q8','q9','q10',
      'q11','q12','q13','q14','q15','q16','q17','q18','q19','q20'
    ]) as required_key(key)
    where nullif(btrim(response_data ->> required_key.key), '') is null
  )
);

create policy "AMR admins can read survey responses"
on public.amr_survey_responses
for select
to authenticated
using ((auth.jwt() -> 'app_metadata' ->> 'role') = 'amr_admin');

revoke all on table public.amr_survey_responses from anon, authenticated;
grant insert on table public.amr_survey_responses to anon, authenticated;
grant select on table public.amr_survey_responses to authenticated;

commit;

-- After creating the admin user in Supabase Authentication, set the trusted role
-- using SQL Editor. Replace the email with the exact admin account email:
-- update auth.users
-- set raw_app_meta_data = coalesce(raw_app_meta_data, '{}'::jsonb) || '{"role":"amr_admin"}'::jsonb
-- where email = 'ADMIN_EMAIL_HERE';
--
-- Never put the service_role/secret key in this project or in config.js.
