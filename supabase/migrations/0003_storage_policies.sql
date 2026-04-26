insert into storage.buckets (id, name, public)
values ('inspection-assets', 'inspection-assets', false)
on conflict (id) do nothing;

create policy inspection_assets_read on storage.objects for select to authenticated using (
  bucket_id = 'inspection-assets'
  and split_part(name, '/', 2)::uuid = public.current_org_id()
);

create policy inspection_assets_insert on storage.objects for insert to authenticated with check (
  bucket_id = 'inspection-assets'
  and split_part(name, '/', 2)::uuid = public.current_org_id()
);

create policy inspection_assets_update on storage.objects for update to authenticated using (
  bucket_id = 'inspection-assets'
  and split_part(name, '/', 2)::uuid = public.current_org_id()
) with check (
  bucket_id = 'inspection-assets'
  and split_part(name, '/', 2)::uuid = public.current_org_id()
);
