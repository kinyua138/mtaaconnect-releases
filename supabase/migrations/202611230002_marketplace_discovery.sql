create table public.categories (
  id uuid primary key default gen_random_uuid(),
  slug text not null unique check (slug ~ '^[a-z0-9]+(-[a-z0-9]+)*$'),
  name text not null check (char_length(name) between 2 and 80),
  icon_key text not null default 'store',
  sort_order smallint not null default 0,
  is_active boolean not null default true,
  created_at timestamptz not null default now()
);

create table public.businesses (
  id uuid primary key default gen_random_uuid(),
  owner_id uuid not null references auth.users (id) on delete cascade,
  category_id uuid not null references public.categories (id) on delete restrict,
  name text not null check (char_length(name) between 2 and 120),
  description text check (description is null or char_length(description) <= 4000),
  county text check (county is null or char_length(county) <= 80),
  neighbourhood text check (neighbourhood is null or char_length(neighbourhood) <= 120),
  address text check (address is null or char_length(address) <= 240),
  phone text check (phone is null or char_length(phone) <= 32),
  whatsapp_number text check (whatsapp_number is null or char_length(whatsapp_number) <= 32),
  profile_photo_url text check (profile_photo_url is null or char_length(profile_photo_url) <= 2048),
  is_published boolean not null default false,
  verification_status text not null default 'pending'
    check (verification_status in ('pending', 'verified', 'rejected', 'suspended')),
  search_document tsvector generated always as (
    to_tsvector('simple', coalesce(name, '') || ' ' || coalesce(description, '') || ' ' ||
      coalesce(county, '') || ' ' || coalesce(neighbourhood, ''))
  ) stored,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  constraint businesses_owner_name_unique unique (owner_id, name)
);

create table public.services (
  id uuid primary key default gen_random_uuid(),
  business_id uuid not null references public.businesses (id) on delete cascade,
  name text not null check (char_length(name) between 2 and 120),
  description text check (description is null or char_length(description) <= 2000),
  price_amount numeric(12, 2) check (price_amount is null or price_amount >= 0),
  price_currency text not null default 'KES' check (price_currency = 'KES'),
  price_unit text check (price_unit is null or char_length(price_unit) <= 40),
  is_active boolean not null default true,
  search_document tsvector generated always as (
    to_tsvector('simple', coalesce(name, '') || ' ' || coalesce(description, ''))
  ) stored,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create index businesses_publication_category_idx
  on public.businesses (category_id, created_at desc)
  where is_published and verification_status = 'verified';
create index businesses_owner_idx on public.businesses (owner_id);
create index businesses_search_document_idx
  on public.businesses using gin (search_document);
create index services_business_idx on public.services (business_id);
create index services_search_document_idx on public.services using gin (search_document);

create function public.set_marketplace_updated_at()
returns trigger
language plpgsql
set search_path = ''
as $$
begin
  new.updated_at := now();
  return new;
end;
$$;

create trigger businesses_set_updated_at
before update on public.businesses
for each row execute function public.set_marketplace_updated_at();

create trigger services_set_updated_at
before update on public.services
for each row execute function public.set_marketplace_updated_at();

alter table public.categories enable row level security;
alter table public.businesses enable row level security;
alter table public.services enable row level security;

create policy categories_public_read
  on public.categories
  for select
  to anon, authenticated
  using (is_active);

grant select on table public.categories to anon, authenticated;

create policy businesses_public_read
  on public.businesses
  for select
  to anon, authenticated
  using (is_published and verification_status = 'verified');

create policy businesses_owner_read
  on public.businesses
  for select
  to authenticated
  using (owner_id = (select auth.uid()));

create policy businesses_owner_insert
  on public.businesses
  for insert
  to authenticated
  with check (
    owner_id = (select auth.uid())
    and not is_published
    and verification_status = 'pending'
  );

create policy businesses_owner_update
  on public.businesses
  for update
  to authenticated
  using (owner_id = (select auth.uid()))
  with check (owner_id = (select auth.uid()));

grant select on table public.businesses to authenticated;
grant insert (owner_id, category_id, name, description, county, neighbourhood, address, phone, whatsapp_number, profile_photo_url)
  on table public.businesses to authenticated;
grant update (category_id, name, description, county, neighbourhood, address, phone, whatsapp_number, profile_photo_url)
  on table public.businesses to authenticated;
revoke all on table public.businesses from anon;
grant select on table public.businesses to anon;

create policy services_public_read
  on public.services
  for select
  to anon, authenticated
  using (
    is_active
    and exists (
      select 1
      from public.businesses as business
      where business.id = business_id
        and business.is_published
        and business.verification_status = 'verified'
    )
  );

create policy services_owner_read
  on public.services
  for select
  to authenticated
  using (
    exists (
      select 1
      from public.businesses as business
      where business.id = business_id
        and business.owner_id = (select auth.uid())
    )
  );

create policy services_owner_insert
  on public.services
  for insert
  to authenticated
  with check (
    exists (
      select 1
      from public.businesses as business
      where business.id = business_id
        and business.owner_id = (select auth.uid())
    )
  );

create policy services_owner_update
  on public.services
  for update
  to authenticated
  using (
    exists (
      select 1
      from public.businesses as business
      where business.id = business_id
        and business.owner_id = (select auth.uid())
    )
  )
  with check (
    exists (
      select 1
      from public.businesses as business
      where business.id = business_id
        and business.owner_id = (select auth.uid())
    )
  );

create policy services_owner_delete
  on public.services
  for delete
  to authenticated
  using (
    exists (
      select 1
      from public.businesses as business
      where business.id = business_id
        and business.owner_id = (select auth.uid())
    )
  );

grant select on table public.services to anon, authenticated;
grant insert (business_id, name, description, price_amount, price_currency, price_unit, is_active)
  on table public.services to authenticated;
grant update (name, description, price_amount, price_currency, price_unit, is_active)
  on table public.services to authenticated;
grant delete on table public.services to authenticated;
revoke all on table public.services from anon;
grant select on table public.services to anon;

create function public.search_public_businesses(
  p_query text default null,
  p_category_id uuid default null,
  p_county text default null,
  p_neighbourhood text default null,
  p_business_id uuid default null,
  p_limit integer default 20,
  p_offset integer default 0
)
returns table (
  id uuid,
  name text,
  description text,
  category_id uuid,
  category_name text,
  category_icon_key text,
  county text,
  neighbourhood text,
  address text,
  phone text,
  whatsapp_number text,
  profile_photo_url text,
  created_at timestamptz,
  services jsonb
)
language sql
stable
set search_path = ''
as $$
  with search_terms as (
    select case
      when nullif(trim(p_query), '') is null then null::tsquery
      else websearch_to_tsquery('simple', p_query)
    end as query
  )
  select
    business.id,
    business.name,
    business.description,
    business.category_id,
    category.name as category_name,
    category.icon_key as category_icon_key,
    business.county,
    business.neighbourhood,
    business.address,
    business.phone,
    business.whatsapp_number,
    business.profile_photo_url,
    business.created_at,
    coalesce((
      select jsonb_agg(jsonb_build_object(
        'id', service.id,
        'name', service.name,
        'description', service.description,
        'price_amount', service.price_amount,
        'price_currency', service.price_currency,
        'price_unit', service.price_unit,
        'is_active', service.is_active
      ) order by service.name)
      from public.services as service
      where service.business_id = business.id
        and service.is_active
    ), '[]'::jsonb) as services
  from public.businesses as business
  join public.categories as category on category.id = business.category_id
  cross join search_terms
  where business.is_published
    and business.verification_status = 'verified'
    and category.is_active
    and (p_business_id is null or business.id = p_business_id)
    and (p_category_id is null or business.category_id = p_category_id)
    and (nullif(trim(p_county), '') is null or business.county = trim(p_county))
    and (nullif(trim(p_neighbourhood), '') is null or business.neighbourhood = trim(p_neighbourhood))
    and (
      search_terms.query is null
      or business.search_document @@ search_terms.query
      or exists (
        select 1
        from public.services as matched_service
        where matched_service.business_id = business.id
          and matched_service.is_active
          and matched_service.search_document @@ search_terms.query
      )
    )
  order by business.created_at desc, business.id
  limit least(greatest(coalesce(p_limit, 20), 1), 50)
  offset greatest(coalesce(p_offset, 0), 0);
$$;

revoke all on function public.search_public_businesses(text, uuid, text, text, uuid, integer, integer)
  from public;
grant execute on function public.search_public_businesses(text, uuid, text, text, uuid, integer, integer)
  to anon, authenticated;
revoke all on function public.set_marketplace_updated_at()
  from public, anon, authenticated;

insert into public.categories (slug, name, icon_key, sort_order)
values
  ('repairs', 'Repairs', 'wrench', 10),
  ('electrical', 'Electrical', 'zap', 20),
  ('cleaning', 'Cleaning', 'sparkles', 30),
  ('automotive', 'Automotive', 'car', 40),
  ('plumbing', 'Plumbing', 'droplet', 50),
  ('moving', 'Moving', 'truck', 60),
  ('beauty-wellness', 'Beauty & wellness', 'heart', 70),
  ('lessons-training', 'Lessons & training', 'book-open', 80)
on conflict (slug) do nothing;
