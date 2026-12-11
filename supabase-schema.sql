-- Run in the Supabase SQL editor. Enable email/password in Authentication settings.
create table if not exists public.profiles (
 id uuid primary key references auth.users(id) on delete cascade,
 display_name text not null default 'Engineer',
 created_at timestamptz not null default now(),
 updated_at timestamptz not null default now()
);
create table if not exists public.learning_progress (
 user_id uuid primary key references auth.users(id) on delete cascade,
 completed_lessons text[] not null default '{}',
 xp integer not null default 0 check (xp >= 0),
 streak integer not null default 0 check (streak >= 0),
 updated_at timestamptz not null default now()
);
alter table public.profiles enable row level security;
alter table public.learning_progress enable row level security;
drop policy if exists "profiles_select_own" on public.profiles;
create policy "profiles_select_own" on public.profiles for select using (auth.uid() = id);
drop policy if exists "profiles_insert_own" on public.profiles;
create policy "profiles_insert_own" on public.profiles for insert with check (auth.uid() = id);
drop policy if exists "profiles_update_own" on public.profiles;
create policy "profiles_update_own" on public.profiles for update using (auth.uid() = id) with check (auth.uid() = id);
drop policy if exists "progress_select_own" on public.learning_progress;
create policy "progress_select_own" on public.learning_progress for select using (auth.uid() = user_id);
drop policy if exists "progress_insert_own" on public.learning_progress;
create policy "progress_insert_own" on public.learning_progress for insert with check (auth.uid() = user_id);
drop policy if exists "progress_update_own" on public.learning_progress;
create policy "progress_update_own" on public.learning_progress for update using (auth.uid() = user_id) with check (auth.uid() = user_id);
create or replace function public.handle_new_user() returns trigger language plpgsql security definer set search_path=public as $$
begin
 insert into public.profiles(id,display_name) values(new.id,coalesce(new.raw_user_meta_data->>'display_name','Engineer'));
 insert into public.learning_progress(user_id) values(new.id);
 return new;
end; $$;
drop trigger if exists on_auth_user_created on auth.users;
create trigger on_auth_user_created after insert on auth.users for each row execute procedure public.handle_new_user();