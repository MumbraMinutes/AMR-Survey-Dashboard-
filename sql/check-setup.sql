-- Read-only checks. Nothing here changes data, tables or policies.
select column_name, data_type from information_schema.columns
 where table_schema='public' and table_name='amr_survey_responses';
select relrowsecurity as rls_on from pg_class where oid='public.amr_survey_responses'::regclass;
select policyname, cmd, roles, qual, with_check from pg_policies
 where schemaname='public' and tablename='amr_survey_responses';
select count(*) as total_responses from public.amr_survey_responses;
select count(*) as admin_users from auth.users where raw_app_meta_data->>'role'='amr_admin';
