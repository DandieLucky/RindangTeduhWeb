-- Apply to an existing Rindang Teduh database as an administrator.
begin;

grant usage on schema public to service_role;
grant select, insert, update, delete
  on public.menu_categories, public.menu_items to service_role;
grant select, insert, update
  on public.cafe_settings, public.reservation_rules, public.reservations to service_role;
grant select, insert on public.activity_logs to service_role;
grant select, update on public.user_profiles to service_role;

commit;
