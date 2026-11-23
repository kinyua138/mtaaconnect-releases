create table public.favorites (
  user_id uuid not null default auth.uid() references auth.users (id) on delete cascade,
  business_id uuid not null references public.businesses (id) on delete cascade,
  created_at timestamptz not null default now(),
  primary key (user_id, business_id)
);

create table public.enquiries (
  id uuid primary key default gen_random_uuid(),
  customer_id uuid not null default auth.uid() references auth.users (id) on delete cascade,
  business_id uuid not null references public.businesses (id) on delete cascade,
  service_id uuid references public.services (id) on delete set null,
  message text not null check (char_length(message) between 1 and 3000),
  status text not null default 'pending'
    check (status in ('pending', 'accepted', 'declined', 'in_progress', 'completed')),
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table public.reviews (
  id uuid primary key default gen_random_uuid(),
  enquiry_id uuid not null unique references public.enquiries (id) on delete cascade,
  business_id uuid not null references public.businesses (id) on delete cascade,
  customer_id uuid not null references auth.users (id) on delete cascade,
  rating smallint not null check (rating between 1 and 5),
  body text check (body is null or char_length(body) <= 2000),
  is_visible boolean not null default true,
  created_at timestamptz not null default now()
);

create index enquiries_customer_recent_idx
  on public.enquiries (customer_id, created_at desc);
create index enquiries_business_status_idx
  on public.enquiries (business_id, status, created_at desc);
create index reviews_business_visible_idx
  on public.reviews (business_id, created_at desc)
  where is_visible;

create function public.set_enquiry_updated_at()
returns trigger
language plpgsql
set search_path = ''
as $$
begin
  new.updated_at := now();
  return new;
end;
$$;

create trigger enquiries_set_updated_at
before update on public.enquiries
for each row execute function public.set_enquiry_updated_at();

create function public.set_review_from_completed_enquiry()
returns trigger
language plpgsql
security definer
set search_path = ''
as $$
declare
  source_customer_id uuid;
  source_business_id uuid;
  source_status text;
begin
  select enquiry.customer_id, enquiry.business_id, enquiry.status
    into source_customer_id, source_business_id, source_status
  from public.enquiries as enquiry
  where enquiry.id = new.enquiry_id;

  if source_customer_id is null
    or source_customer_id <> (select auth.uid())
    or source_status <> 'completed' then
    raise exception using
      errcode = '42501',
      message = 'A review can only be submitted by the customer after a completed enquiry.';
  end if;

  new.customer_id := source_customer_id;
  new.business_id := source_business_id;
  return new;
end;
$$;

create trigger reviews_from_completed_enquiry
before insert on public.reviews
for each row execute function public.set_review_from_completed_enquiry();

alter table public.favorites enable row level security;
alter table public.enquiries enable row level security;
alter table public.reviews enable row level security;

create policy favorites_select_own
  on public.favorites
  for select
  to authenticated
  using (user_id = (select auth.uid()));

create policy favorites_insert_own_public_business
  on public.favorites
  for insert
  to authenticated
  with check (
    user_id = (select auth.uid())
    and exists (
      select 1
      from public.businesses as business
      where business.id = business_id
        and business.is_published
        and business.verification_status = 'verified'
    )
  );

create policy favorites_delete_own
  on public.favorites
  for delete
  to authenticated
  using (user_id = (select auth.uid()));

grant select, delete on table public.favorites to authenticated;
grant insert (business_id) on table public.favorites to authenticated;
revoke all on table public.favorites from anon;

create policy enquiries_customer_read
  on public.enquiries
  for select
  to authenticated
  using (customer_id = (select auth.uid()));

create policy enquiries_provider_read
  on public.enquiries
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

create policy enquiries_customer_insert
  on public.enquiries
  for insert
  to authenticated
  with check (
    customer_id = (select auth.uid())
    and status = 'pending'
    and exists (
      select 1
      from public.businesses as business
      where business.id = business_id
        and business.is_published
        and business.verification_status = 'verified'
    )
    and (
      service_id is null
      or exists (
        select 1
        from public.services as service
        where service.id = service_id
          and service.business_id = business_id
          and service.is_active
      )
    )
  );

grant select on table public.enquiries to authenticated;
grant insert (business_id, service_id, message) on table public.enquiries to authenticated;
revoke all on table public.enquiries from anon, authenticated;
grant select on table public.enquiries to authenticated;
grant insert (business_id, service_id, message) on table public.enquiries to authenticated;

create policy reviews_public_read
  on public.reviews
  for select
  to anon, authenticated
  using (
    is_visible
    and exists (
      select 1
      from public.businesses as business
      where business.id = business_id
        and business.is_published
        and business.verification_status = 'verified'
    )
  );

create policy reviews_customer_read_own
  on public.reviews
  for select
  to authenticated
  using (customer_id = (select auth.uid()));

create policy reviews_customer_insert_completed_enquiry
  on public.reviews
  for insert
  to authenticated
  with check (
    customer_id = (select auth.uid())
    and exists (
      select 1
      from public.enquiries as enquiry
      where enquiry.id = enquiry_id
        and enquiry.customer_id = (select auth.uid())
        and enquiry.business_id = business_id
        and enquiry.status = 'completed'
    )
  );

grant select on table public.reviews to anon, authenticated;
grant insert (enquiry_id, rating, body) on table public.reviews to authenticated;
revoke insert, update, delete on table public.reviews from anon, authenticated;
grant insert (enquiry_id, rating, body) on table public.reviews to authenticated;

create function public.update_enquiry_status(
  p_enquiry_id uuid,
  p_status text
)
returns public.enquiries
language plpgsql
security definer
set search_path = ''
as $$
declare
  current_enquiry public.enquiries;
begin
  select enquiry.*
    into current_enquiry
  from public.enquiries as enquiry
  join public.businesses as business on business.id = enquiry.business_id
  where enquiry.id = p_enquiry_id
    and business.owner_id = (select auth.uid())
  for update of enquiry;

  if not found then
    raise exception using errcode = '42501', message = 'Enquiry is not available to this provider.';
  end if;

  if not (
    (current_enquiry.status = 'pending' and p_status in ('accepted', 'declined'))
    or (current_enquiry.status = 'accepted' and p_status in ('in_progress', 'declined'))
    or (current_enquiry.status = 'in_progress' and p_status = 'completed')
  ) then
    raise exception using errcode = '22023', message = 'Invalid enquiry status transition.';
  end if;

  update public.enquiries as enquiry
    set status = p_status
    where enquiry.id = p_enquiry_id
    returning enquiry.* into current_enquiry;

  return current_enquiry;
end;
$$;

revoke all on function public.update_enquiry_status(uuid, text) from public, anon;
grant execute on function public.update_enquiry_status(uuid, text) to authenticated;
revoke all on function public.set_enquiry_updated_at() from public, anon, authenticated;
revoke all on function public.set_review_from_completed_enquiry() from public, anon, authenticated;
