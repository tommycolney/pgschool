-- PG HSS Student Portal — suggested schema (run in Supabase SQL Editor)
-- Auth users live in auth.users. Link each student with public.profiles.

-- ---------------------------------------------------------------------------
-- Profiles (1:1 with auth.users)
-- ---------------------------------------------------------------------------
create table if not exists public.profiles (
  id uuid primary key references auth.users (id) on delete cascade,
  student_id text not null unique,
  full_name text,
  class_name text,
  phone text,
  created_at timestamptz default now()
);

alter table public.profiles enable row level security;

create policy "Users read own profile"
  on public.profiles for select
  using (auth.uid() = id);

create policy "Users update own profile"
  on public.profiles for update
  using (auth.uid() = id);

-- On signup, optional trigger to create profile (or insert via admin API):
-- create function public.handle_new_user() ... insert into public.profiles (id, student_id) ...

-- ---------------------------------------------------------------------------
-- Assignments + storage
-- file_path points to a bucket object (e.g. assignments/{id}/file.pdf)
-- ---------------------------------------------------------------------------
create table if not exists public.assignments (
  id uuid primary key default gen_random_uuid(),
  title text not null,
  description text,
  class_name text,
  due_at timestamptz,
  file_path text,
  created_at timestamptz default now()
);

alter table public.assignments enable row level security;

-- Example: students in the same class can read (customize to your model)
create policy "Authenticated read assignments"
  on public.assignments for select
  to authenticated
  using (true);

-- ---------------------------------------------------------------------------
-- Fee installments
-- ---------------------------------------------------------------------------
create table if not exists public.fee_installments (
  id uuid primary key default gen_random_uuid(),
  student_id text not null references public.profiles (student_id) on delete cascade,
  label text not null,
  amount numeric(12, 2) not null,
  due_date date,
  status text not null check (status in ('pending', 'paid', 'waived')),
  paid_at date,
  created_at timestamptz default now()
);

create index if not exists fee_installments_student_id_idx
  on public.fee_installments (student_id);

alter table public.fee_installments enable row level security;

create policy "Students read own fees"
  on public.fee_installments for select
  to authenticated
  using (
    student_id = (select p.student_id from public.profiles p where p.id = auth.uid())
  );

-- ---------------------------------------------------------------------------
-- Notices (realtime broadcast)
-- ---------------------------------------------------------------------------
create table if not exists public.notices (
  id uuid primary key default gen_random_uuid(),
  title text not null,
  body text,
  created_at timestamptz default now()
);

alter table public.notices enable row level security;
alter table public.notices replica identity full;

create policy "Authenticated read notices"
  on public.notices for select
  to authenticated
  using (true);

-- In Supabase Dashboard: Database → Replication → enable for `notices` for Realtime

-- ---------------------------------------------------------------------------
-- Exam results (strict per-student)
-- ---------------------------------------------------------------------------
create table if not exists public.exam_results (
  id uuid primary key default gen_random_uuid(),
  student_id text not null references public.profiles (student_id) on delete cascade,
  exam_name text not null,
  subject text not null,
  max_marks numeric(8, 2) not null,
  marks_obtained numeric(8, 2) not null,
  created_at timestamptz default now()
);

create index if not exists exam_results_student_id_idx
  on public.exam_results (student_id);

alter table public.exam_results enable row level security;

create policy "Students read own results"
  on public.exam_results for select
  to authenticated
  using (
    student_id = (select p.student_id from public.profiles p where p.id = auth.uid())
  );

-- ---------------------------------------------------------------------------
-- Storage (private files for assignments) — create bucket in Dashboard
-- bucket: assignment-files, RLS so students only download allowed paths
-- ---------------------------------------------------------------------------
