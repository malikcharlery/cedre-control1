alter table public.organizations enable row level security;
alter table public.profiles enable row level security;
alter table public.vehicles enable row level security;
alter table public.equipment_items enable row level security;
alter table public.inspections enable row level security;
alter table public.inspection_assets enable row level security;
alter table public.inspection_photos enable row level security;
alter table public.inspection_signatures enable row level security;
alter table public.inspection_reports enable row level security;
alter table public.audit_logs enable row level security;

create or replace function public.current_profile_id()
returns uuid
language sql
stable
security definer
set search_path = public
as $$
  select id from public.profiles where auth_user_id = auth.uid() and active = true limit 1;
$$;

create or replace function public.current_org_id()
returns uuid
language sql
stable
security definer
set search_path = public
as $$
  select organization_id from public.profiles where auth_user_id = auth.uid() and active = true limit 1;
$$;

create or replace function public.current_role()
returns public.user_role
language sql
stable
security definer
set search_path = public
as $$
  select role from public.profiles where auth_user_id = auth.uid() and active = true limit 1;
$$;

create or replace function public.is_admin()
returns boolean
language sql
stable
security definer
set search_path = public
as $$
  select coalesce(public.current_role() = 'admin', false);
$$;

create policy organizations_read_own on public.organizations for select to authenticated using (id = public.current_org_id());

create policy profiles_read_own_org on public.profiles for select to authenticated using (organization_id = public.current_org_id());
create policy profiles_admin_insert on public.profiles for insert to authenticated with check (public.is_admin() and organization_id = public.current_org_id());
create policy profiles_admin_update on public.profiles for update to authenticated using (public.is_admin() and organization_id = public.current_org_id()) with check (public.is_admin() and organization_id = public.current_org_id());

create policy vehicles_read_own_org on public.vehicles for select to authenticated using (organization_id = public.current_org_id());
create policy vehicles_admin_write on public.vehicles for all to authenticated using (public.is_admin() and organization_id = public.current_org_id()) with check (public.is_admin() and organization_id = public.current_org_id());

create policy equipment_read_own_org on public.equipment_items for select to authenticated using (organization_id = public.current_org_id());
create policy equipment_admin_write on public.equipment_items for all to authenticated using (public.is_admin() and organization_id = public.current_org_id()) with check (public.is_admin() and organization_id = public.current_org_id());

create policy inspections_read_scope on public.inspections for select to authenticated using (
  organization_id = public.current_org_id() and (public.is_admin() or driver_id = public.current_profile_id())
);
create policy inspections_driver_insert on public.inspections for insert to authenticated with check (
  organization_id = public.current_org_id() and driver_id = public.current_profile_id()
);
create policy inspections_admin_insert on public.inspections for insert to authenticated with check (
  public.is_admin() and organization_id = public.current_org_id()
);
create policy inspections_driver_update_draft on public.inspections for update to authenticated using (
  organization_id = public.current_org_id() and driver_id = public.current_profile_id() and status = 'draft'
) with check (
  organization_id = public.current_org_id() and driver_id = public.current_profile_id()
);
create policy inspections_admin_update on public.inspections for update to authenticated using (
  public.is_admin() and organization_id = public.current_org_id()
) with check (
  public.is_admin() and organization_id = public.current_org_id()
);

create policy inspection_assets_scope on public.inspection_assets for all to authenticated using (
  exists (select 1 from public.inspections i where i.id = inspection_id and i.organization_id = public.current_org_id() and (public.is_admin() or i.driver_id = public.current_profile_id()))
) with check (
  exists (select 1 from public.inspections i where i.id = inspection_id and i.organization_id = public.current_org_id() and (public.is_admin() or i.driver_id = public.current_profile_id()))
);

create policy inspection_photos_scope on public.inspection_photos for all to authenticated using (
  exists (select 1 from public.inspections i where i.id = inspection_id and i.organization_id = public.current_org_id() and (public.is_admin() or i.driver_id = public.current_profile_id()))
) with check (
  exists (select 1 from public.inspections i where i.id = inspection_id and i.organization_id = public.current_org_id() and (public.is_admin() or i.driver_id = public.current_profile_id()))
);

create policy inspection_signatures_scope on public.inspection_signatures for all to authenticated using (
  exists (select 1 from public.inspections i where i.id = inspection_id and i.organization_id = public.current_org_id() and (public.is_admin() or i.driver_id = public.current_profile_id()))
) with check (
  exists (select 1 from public.inspections i where i.id = inspection_id and i.organization_id = public.current_org_id() and (public.is_admin() or i.driver_id = public.current_profile_id()))
);

create policy inspection_reports_read_scope on public.inspection_reports for select to authenticated using (
  exists (select 1 from public.inspections i where i.id = inspection_id and i.organization_id = public.current_org_id() and (public.is_admin() or i.driver_id = public.current_profile_id()))
);
create policy audit_admin_read on public.audit_logs for select to authenticated using (public.is_admin() and organization_id = public.current_org_id());
