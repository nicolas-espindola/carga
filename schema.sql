-- Carga · tablas para sincronizar entre dispositivos (Supabase)
create table if not exists public.gym_routines (
  id text primary key,
  user_id uuid not null default auth.uid() references auth.users(id) on delete cascade,
  data jsonb,
  updated_at timestamptz not null default now(),
  deleted boolean not null default false
);
create table if not exists public.gym_sessions (
  id text primary key,
  user_id uuid not null default auth.uid() references auth.users(id) on delete cascade,
  data jsonb,
  updated_at timestamptz not null default now(),
  deleted boolean not null default false
);
create index if not exists gym_routines_user_upd on public.gym_routines (user_id, updated_at);
create index if not exists gym_sessions_user_upd on public.gym_sessions (user_id, updated_at);

alter table public.gym_routines enable row level security;
alter table public.gym_sessions enable row level security;

create policy "own routines" on public.gym_routines for all
  using (user_id = auth.uid()) with check (user_id = auth.uid());
create policy "own sessions" on public.gym_sessions for all
  using (user_id = auth.uid()) with check (user_id = auth.uid());

-- Vista útil para consultar progreso desde SQL (peso máximo por ejercicio y fecha)
create or replace view public.gym_progreso as
select s.user_id,
       (s.data->>'date')::date as fecha,
       e->>'n' as ejercicio,
       max((st->>'kg')::numeric) as kg_max,
       sum(coalesce((st->>'kg')::numeric,0) * coalesce((st->>'r')::numeric,0))
         filter (where (st->>'ok')::boolean) as volumen
from public.gym_sessions s
cross join lateral jsonb_array_elements(s.data->'entries') e
cross join lateral jsonb_array_elements(e->'sets') st
where not s.deleted
group by 1,2,3;
alter view public.gym_progreso set (security_invoker = true);
