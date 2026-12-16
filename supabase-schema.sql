-- 3ALOG PDCO | Modelo compartilhado sem login.
-- ATENÇÃO: as políticas anon abaixo permitem leitura e alteração pública.
-- Execute somente com autorização da TI e não armazene dados confidenciais.
create table if not exists public.daily_reports (
 report_date date primary key,
 rem_planned integer not null default 0 check(rem_planned>=0),
 rem_done integer not null default 0 check(rem_done>=0),
 empty_in_planned integer not null default 0 check(empty_in_planned>=0),
 empty_in_done integer not null default 0 check(empty_in_done>=0),
 empty_out_planned integer not null default 0 check(empty_out_planned>=0),
 empty_out_done integer not null default 0 check(empty_out_done>=0),
 full_in_planned integer not null default 0 check(full_in_planned>=0),
 full_in_done integer not null default 0 check(full_in_done>=0),
 full_out_planned integer not null default 0 check(full_out_planned>=0),
 full_out_done integer not null default 0 check(full_out_done>=0),
 prestack_planned integer not null default 0 check(prestack_planned>=0),
 prestack_done integer not null default 0 check(prestack_done>=0),
 full_occupancy integer not null default 0 check(full_occupancy>=0),
 empty_occupancy integer not null default 0 check(empty_occupancy>=0),
 capacity integer not null default 0 check(capacity>=0),
 notes text not null default '',
 updated_by text not null default 'Não informado',
 updated_at timestamptz not null default now()
);
-- A tabela já é criada acima com todas as colunas necessárias.
alter table public.daily_reports enable row level security;
drop policy if exists "public_read_daily_reports" on public.daily_reports;
drop policy if exists "public_insert_daily_reports" on public.daily_reports;
drop policy if exists "public_update_daily_reports" on public.daily_reports;
drop policy if exists "public_delete_daily_reports" on public.daily_reports;
create policy "public_read_daily_reports" on public.daily_reports for select to anon,authenticated using(true);
create policy "public_insert_daily_reports" on public.daily_reports for insert to anon,authenticated with check(true);
create policy "public_update_daily_reports" on public.daily_reports for update to anon,authenticated using(true) with check(true);
create policy "public_delete_daily_reports" on public.daily_reports for delete to anon,authenticated using(true);
grant select,insert,update,delete on public.daily_reports to anon,authenticated;
create or replace function public.set_daily_reports_updated_at() returns trigger language plpgsql as $$ begin new.updated_at=now(); return new; end; $$;
drop trigger if exists daily_reports_updated_at on public.daily_reports;
create trigger daily_reports_updated_at before update on public.daily_reports for each row execute function public.set_daily_reports_updated_at();
