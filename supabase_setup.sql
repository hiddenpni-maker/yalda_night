-- این کد را در بخش SQL Editor پنل رایگان Supabase اجرا کن:
create table if not exists public.yalda_gifts (
  id bigint generated always as identity primary key,
  host_slug text not null,
  sender text not null default 'یک دوستِ ناشناس',
  anonymous boolean not null default false,
  gift text not null default 'pomegranate',
  message text not null,
  photo_data text,
  voice_data text,
  created_at timestamptz not null default now()
);

-- فعال‌سازی دسترسی امن خواندن و ارسال هدیه برای کاربران سایت (RLS)
alter table public.yalda_gifts enable row level security;

create policy "Anyone can read yalda gifts"
  on public.yalda_gifts for select
  using (true);

create policy "Anyone can send yalda gifts"
  on public.yalda_gifts for insert
  with check (char_length(message) <= 300);
