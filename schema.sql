-- ZEXA complete database schema. Run once in Supabase SQL Editor.
create extension if not exists pgcrypto;
create table if not exists public.agent_tasks(
 id uuid primary key default gen_random_uuid(),user_id uuid not null references auth.users(id) on delete cascade,
 title text not null,description text,status text not null default 'completed' check(status in('pending','in_progress','completed','cancelled')),
 created_at timestamptz not null default now());
create table if not exists public.agent_approvals(
 id uuid primary key default gen_random_uuid(),user_id uuid not null references auth.users(id) on delete cascade,
 title text not null,description text,action_type text not null,payload jsonb not null default '{}'::jsonb,
 status text not null default 'pending' check(status in('pending','approved','rejected')),created_at timestamptz not null default now(),reviewed_at timestamptz);
create table if not exists public.agent_activity(
 id uuid primary key default gen_random_uuid(),user_id uuid not null references auth.users(id) on delete cascade,
 event_type text not null,details text,created_at timestamptz not null default now());
create table if not exists public.agent_memories(
 id uuid primary key default gen_random_uuid(),user_id uuid not null references auth.users(id) on delete cascade,
 content text not null,approved boolean not null default true,created_at timestamptz not null default now());
create table if not exists public.agent_research(
 id uuid primary key default gen_random_uuid(),user_id uuid not null references auth.users(id) on delete cascade,
 title text not null,description text,sources jsonb not null default '[]'::jsonb,created_at timestamptz not null default now());
alter table public.agent_tasks enable row level security;alter table public.agent_approvals enable row level security;
alter table public.agent_activity enable row level security;alter table public.agent_memories enable row level security;alter table public.agent_research enable row level security;
drop policy if exists tasks_owner_all on public.agent_tasks;
create policy tasks_owner_all on public.agent_tasks for all to authenticated using(auth.uid()=user_id) with check(auth.uid()=user_id);
drop policy if exists approvals_owner_all on public.agent_approvals;
create policy approvals_owner_all on public.agent_approvals for all to authenticated using(auth.uid()=user_id) with check(auth.uid()=user_id);
drop policy if exists activity_owner_all on public.agent_activity;
create policy activity_owner_all on public.agent_activity for all to authenticated using(auth.uid()=user_id) with check(auth.uid()=user_id);
drop policy if exists memories_owner_all on public.agent_memories;
create policy memories_owner_all on public.agent_memories for all to authenticated using(auth.uid()=user_id) with check(auth.uid()=user_id);
drop policy if exists research_owner_all on public.agent_research;
create policy research_owner_all on public.agent_research for all to authenticated using(auth.uid()=user_id) with check(auth.uid()=user_id);
create index if not exists tasks_user_created on public.agent_tasks(user_id,created_at desc);
create index if not exists approvals_user_status on public.agent_approvals(user_id,status,created_at desc);
create index if not exists activity_user_created on public.agent_activity(user_id,created_at desc);
create index if not exists memories_user_created on public.agent_memories(user_id,created_at desc);
create index if not exists research_user_created on public.agent_research(user_id,created_at desc);
