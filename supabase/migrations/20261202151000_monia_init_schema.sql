create schema if not exists monia;
comment on schema monia is 'Mon IA : marketplace d''assistants experts. Schéma isolé, ne touche pas aux tables public.';

create table monia.creators (
  id uuid primary key default gen_random_uuid(),
  user_id uuid references auth.users(id) on delete set null,
  display_name text not null,
  expertise text not null,
  bio text,
  proof_url text,
  verified_at timestamptz,
  rights_declared_at timestamptz,
  created_at timestamptz not null default now()
);

create table monia.assistants (
  id uuid primary key default gen_random_uuid(),
  creator_id uuid not null references monia.creators(id) on delete cascade,
  slug text not null unique,
  title text not null,
  niche text not null,
  short_description text not null,
  status text not null default 'draft' check (status in ('draft','in_review','published','suspended')),
  is_internal boolean not null default false,
  created_at timestamptz not null default now(),
  published_at timestamptz
);

create table monia.assistant_versions (
  id uuid primary key default gen_random_uuid(),
  assistant_id uuid not null references monia.assistants(id) on delete cascade,
  version int not null,
  system_instructions text not null,
  model text not null,
  created_at timestamptz not null default now(),
  unique (assistant_id, version)
);

create table monia.sources (
  id uuid primary key default gen_random_uuid(),
  assistant_id uuid not null references monia.assistants(id) on delete cascade,
  title text not null,
  url text,
  license text not null check (license in ('public_official','owned_by_creator','licensed','other')),
  content text,
  created_at timestamptz not null default now()
);

create table monia.benchmark_questions (
  id uuid primary key default gen_random_uuid(),
  niche text not null,
  question text not null,
  source_url text,
  created_at timestamptz not null default now()
);

create table monia.benchmark_results (
  id uuid primary key default gen_random_uuid(),
  question_id uuid not null references monia.benchmark_questions(id) on delete cascade,
  assistant_version_id uuid references monia.assistant_versions(id) on delete cascade,
  baseline_model text,
  assistant_score numeric(3,1) check (assistant_score between 0 and 10),
  baseline_score numeric(3,1) check (baseline_score between 0 and 10),
  blind boolean not null default true,
  notes text,
  created_at timestamptz not null default now()
);

create table monia.usages (
  id uuid primary key default gen_random_uuid(),
  assistant_id uuid not null references monia.assistants(id) on delete cascade,
  user_id uuid references auth.users(id) on delete set null,
  agent_client text,
  is_internal boolean not null default false,
  is_bot_suspected boolean not null default false,
  question_chars int not null default 0,
  answer_chars int not null default 0,
  started_at timestamptz not null default now()
);
comment on table monia.usages is 'Une ligne par session. Qualifiée = compte authentifié ou agent déclaré, question et réponse non vides, non interne, non robot, max 1 par assistant/utilisateur/30 min (voir vue).';

create table monia.ratings (
  id uuid primary key default gen_random_uuid(),
  usage_id uuid not null references monia.usages(id) on delete cascade,
  stars int check (stars between 1 and 5),
  report_reason text,
  created_at timestamptz not null default now()
);

create table monia.waitlist (
  id uuid primary key default gen_random_uuid(),
  email text not null unique,
  role text not null check (role in ('user','creator')),
  niche_interest text,
  consent_at timestamptz not null,
  created_at timestamptz not null default now()
);

create view monia.qualified_usages with (security_invoker = true) as
select distinct on (assistant_id, coalesce(user_id::text, agent_client), date_trunc('hour', started_at), (extract(minute from started_at)::int / 30))
  *
from monia.usages
where not is_internal and not is_bot_suspected
  and question_chars > 0 and answer_chars > 0
  and (user_id is not null or agent_client is not null)
order by assistant_id, coalesce(user_id::text, agent_client), date_trunc('hour', started_at), (extract(minute from started_at)::int / 30), started_at;

alter table monia.creators enable row level security;
alter table monia.assistants enable row level security;
alter table monia.assistant_versions enable row level security;
alter table monia.sources enable row level security;
alter table monia.benchmark_questions enable row level security;
alter table monia.benchmark_results enable row level security;
alter table monia.usages enable row level security;
alter table monia.ratings enable row level security;
alter table monia.waitlist enable row level security;

revoke all on schema monia from anon, authenticated;
revoke all on all tables in schema monia from anon, authenticated;
