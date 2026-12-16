-- EduPath dynamic categories + multi-category articles
create extension if not exists pgcrypto;
create table if not exists public.categories (id uuid primary key default gen_random_uuid(), name text not null unique, slug text not null unique, description text default '', created_at timestamptz not null default now());
insert into public.categories(name,slug,description) values ('Scholarships','scholarships','Funding opportunities and application guidance.'),('Tech Awareness','tech-awareness','AI, cybersecurity and useful digital skills.'),('Study Visas','study-visas','Student visa and study-abroad guidance.'),('Jobs','jobs','Student jobs, internships and career opportunities.') on conflict(slug) do nothing;
create table if not exists public.articles (id uuid primary key default gen_random_uuid(),title text not null,slug text not null unique,category text not null default 'Scholarships',categories text[] not null default '{}',excerpt text,cover_image text,content text not null default '',apply_label text,apply_url text,status text not null default 'draft' check(status in ('draft','published')),created_at timestamptz not null default now(),updated_at timestamptz not null default now());
alter table public.articles add column if not exists categories text[] not null default '{}';
alter table public.articles drop constraint if exists articles_category_check;
update public.articles set categories=array[category] where cardinality(categories)=0;
create index if not exists articles_status_created_idx on public.articles(status,created_at desc); create index if not exists articles_category_idx on public.articles using gin(categories);
alter table public.articles enable row level security; alter table public.categories enable row level security;
drop policy if exists "Public can read published articles" on public.articles; create policy "Public can read published articles" on public.articles for select to anon,authenticated using(status='published');
drop policy if exists "Admins can manage articles" on public.articles; create policy "Admins can manage articles" on public.articles for all to authenticated using((auth.jwt()->'app_metadata'->>'role')='admin') with check((auth.jwt()->'app_metadata'->>'role')='admin');
drop policy if exists "Public can read categories" on public.categories; create policy "Public can read categories" on public.categories for select to anon,authenticated using(true);
drop policy if exists "Admins can manage categories" on public.categories; create policy "Admins can manage categories" on public.categories for all to authenticated using((auth.jwt()->'app_metadata'->>'role')='admin') with check((auth.jwt()->'app_metadata'->>'role')='admin');
-- After creating your admin in Supabase Auth, grant the admin role:
-- update auth.users set raw_app_meta_data=coalesce(raw_app_meta_data,'{}'::jsonb)||'{"role":"admin"}'::jsonb where email='YOUR_ADMIN_EMAIL';
