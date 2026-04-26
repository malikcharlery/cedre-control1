create extension if not exists pgcrypto;

create type public.user_role as enum ('admin', 'driver');
create type public.inspection_type as enum ('departure', 'return');
create type public.inspection_status as enum ('draft', 'submitted', 'signed', 'cancelled');
create type public.fuel_level as enum ('empty', 'quarter', 'half', 'threeQuarter', 'full');
create type public.asset_type as enum ('phone', 'fuelCard', 'gasBadge');
create type public.departure_asset_status as enum ('handed', 'notHanded');
create type public.return_asset_status as enum ('returned', 'notReturned', 'notApplicable');
create type public.return_vehicle_choice as enum ('same', 'different', 'manual');
create type public.photo_type as enum ('guided', 'issue');

create table public.organizations (
  id uuid primary key default gen_random_uuid(),
  name text not null,
  created_at timestamptz not null default now()
);

create table public.profiles (
  id uuid primary key default gen_random_uuid(),
  auth_user_id uuid not null unique references auth.users(id) on delete cascade,
  organization_id uuid not null references public.organizations(id) on delete cascade,
  role public.user_role not null default 'driver',
  first_name text,
  last_name text not null,
  phone text,
  active boolean not null default true,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table public.vehicles (
  id uuid primary key default gen_random_uuid(),
  organization_id uuid not null references public.organizations(id) on delete cascade,
  plate text not null,
  model text not null,
  fleet_number text,
  active boolean not null default true,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  unique (organization_id, plate)
);

create table public.equipment_items (
  id uuid primary key default gen_random_uuid(),
  organization_id uuid not null references public.organizations(id) on delete cascade,
  type public.asset_type not null,
  label text not null,
  identifier text,
  active boolean not null default true,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table public.inspections (
  id uuid primary key default gen_random_uuid(),
  organization_id uuid not null references public.organizations(id) on delete cascade,
  type public.inspection_type not null,
  status public.inspection_status not null default 'draft',
  driver_id uuid not null references public.profiles(id),
  vehicle_id uuid not null references public.vehicles(id),
  departure_inspection_id uuid references public.inspections(id),
  return_vehicle_choice public.return_vehicle_choice,
  mileage integer not null check (mileage >= 0),
  fuel_level public.fuel_level not null,
  has_issue boolean not null default false,
  issue_zones text[] not null default '{}',
  issue_comment text,
  signed_at timestamptz,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table public.inspection_assets (
  id uuid primary key default gen_random_uuid(),
  inspection_id uuid not null references public.inspections(id) on delete cascade,
  type public.asset_type not null,
  equipment_item_id uuid references public.equipment_items(id),
  departure_status public.departure_asset_status,
  return_status public.return_asset_status,
  identifier text,
  comment text,
  created_at timestamptz not null default now(),
  unique (inspection_id, type)
);

create table public.inspection_photos (
  id uuid primary key default gen_random_uuid(),
  inspection_id uuid not null references public.inspections(id) on delete cascade,
  type public.photo_type not null,
  label text not null,
  storage_path text not null,
  sort_order integer not null default 0,
  created_at timestamptz not null default now()
);

create table public.inspection_signatures (
  id uuid primary key default gen_random_uuid(),
  inspection_id uuid not null unique references public.inspections(id) on delete cascade,
  signer_name text not null,
  storage_path text not null,
  signed_at timestamptz not null
);

create table public.inspection_reports (
  id uuid primary key default gen_random_uuid(),
  inspection_id uuid not null unique references public.inspections(id) on delete cascade,
  pdf_storage_path text not null,
  generated_at timestamptz not null default now()
);

create table public.audit_logs (
  id uuid primary key default gen_random_uuid(),
  organization_id uuid not null references public.organizations(id) on delete cascade,
  actor_profile_id uuid references public.profiles(id),
  action text not null,
  entity_type text not null,
  entity_id uuid,
  metadata jsonb not null default '{}',
  created_at timestamptz not null default now()
);

create index profiles_org_role_idx on public.profiles(organization_id, role);
create index vehicles_org_active_idx on public.vehicles(organization_id, active);
create index inspections_org_created_idx on public.inspections(organization_id, created_at desc);
create index inspections_driver_type_idx on public.inspections(driver_id, type, created_at desc);
create index inspection_photos_inspection_idx on public.inspection_photos(inspection_id, sort_order);
