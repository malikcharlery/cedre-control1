insert into public.organizations (id, name)
values ('00000000-0000-0000-0000-000000000001', 'CEDRE Demo')
on conflict (id) do nothing;

insert into public.vehicles (organization_id, plate, model, fleet_number)
values
  ('00000000-0000-0000-0000-000000000001', 'AB-123-CD', 'Renault Master', 'NORD-01'),
  ('00000000-0000-0000-0000-000000000001', 'EF-456-GH', 'Peugeot Expert', 'MAINT-03')
on conflict (organization_id, plate) do nothing;

insert into public.equipment_items (organization_id, type, label, identifier)
values
  ('00000000-0000-0000-0000-000000000001', 'phone', 'Telephone 12', '12'),
  ('00000000-0000-0000-0000-000000000001', 'fuelCard', 'Carte carburant principale', 'CARTE-01'),
  ('00000000-0000-0000-0000-000000000001', 'gasBadge', 'Badge gaz principal', 'GAZ-01');
