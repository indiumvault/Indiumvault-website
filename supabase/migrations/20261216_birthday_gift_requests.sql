create table if not exists public.birthday_gift_requests (
  id bigint generated always as identity primary key,
  friend_name text not null default 'Athul',
  gift_choice text not null check (gift_choice in ('Google Play Gift Card','Amazon Gift Card','Steam Gift Card','Roblox Gift Card','Other Gift Card')),
  email text not null,
  details text,
  gift_value_inr integer not null default 10 check (gift_value_inr = 10),
  created_at timestamptz not null default now()
);
alter table public.birthday_gift_requests enable row level security;
revoke all on public.birthday_gift_requests from anon, authenticated;
grant insert on public.birthday_gift_requests to anon;
drop policy if exists "Allow birthday gift request submissions" on public.birthday_gift_requests;
create policy "Allow birthday gift request submissions"
on public.birthday_gift_requests for insert to anon
with check (
  friend_name = 'Athul'
  and gift_value_inr = 10
  and length(email) between 5 and 254
  and position('@' in email) > 1
  and gift_choice in ('Google Play Gift Card','Amazon Gift Card','Steam Gift Card','Roblox Gift Card','Other Gift Card')
);
