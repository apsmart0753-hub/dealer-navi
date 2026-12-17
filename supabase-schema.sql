-- 대리점 내비(dealer-navi) 실시간 동기화용 Supabase 스키마
-- Supabase Dashboard → SQL Editor 에 그대로 붙여 넣고 Run 하면 된다.
-- 두 사람이 별도 로그인 없이 같은 웹 링크에서 함께 쓰므로 anon 역할에 읽기/쓰기를 모두 허용한다.

-- 1) 동선 (담은 대리점 + 순서)
create table if not exists public.navi_route (
  dealer_id  text primary key,
  position   int  not null default 0,
  updated_at timestamptz not null default now()
);

-- 2) 방문 확인
create table if not exists public.navi_visits (
  dealer_id  text primary key,
  visited    boolean not null default true,
  updated_at timestamptz not null default now()
);

-- 3) 회차 (본사 전수 방문 완료 시 1회차씩 증가)
create table if not exists public.navi_cycles (
  cycle        int primary key,
  count        int not null default 0,
  completed_at timestamptz not null default now()
);

-- 4) 코멘트 + 녹음 URL
create table if not exists public.navi_comments (
  id         text primary key,
  dealer_id  text not null,
  body       text not null default '',
  audio_url  text,
  mime       text default '',
  bytes      int  default 0,
  author     text default '팀',
  created_at timestamptz not null default now()
);
create index if not exists navi_comments_dealer_idx on public.navi_comments (dealer_id);
create index if not exists navi_comments_created_idx on public.navi_comments (created_at desc);

-- 4-1) Data API(anon 키) 권한 — 대시보드 설정에 관계없이 명시적으로 부여
grant usage on schema public to anon, authenticated;
grant select, insert, update, delete on public.navi_route    to anon, authenticated;
grant select, insert, update, delete on public.navi_visits   to anon, authenticated;
grant select, insert, update, delete on public.navi_cycles   to anon, authenticated;
grant select, insert, update, delete on public.navi_comments to anon, authenticated;

-- 5) RLS: anon 키로 읽기/쓰기 허용 (공유 링크 방식)
alter table public.navi_route    enable row level security;
alter table public.navi_visits   enable row level security;
alter table public.navi_cycles   enable row level security;
alter table public.navi_comments enable row level security;

drop policy if exists navi_route_all    on public.navi_route;
drop policy if exists navi_visits_all   on public.navi_visits;
drop policy if exists navi_cycles_all   on public.navi_cycles;
drop policy if exists navi_comments_all on public.navi_comments;

create policy navi_route_all    on public.navi_route    for all to anon, authenticated using (true) with check (true);
create policy navi_visits_all   on public.navi_visits   for all to anon, authenticated using (true) with check (true);
create policy navi_cycles_all   on public.navi_cycles   for all to anon, authenticated using (true) with check (true);
create policy navi_comments_all on public.navi_comments for all to anon, authenticated using (true) with check (true);

-- 6) 실시간(Realtime) 발행에 테이블 추가
do $$
begin
  begin execute 'alter publication supabase_realtime add table public.navi_route';    exception when duplicate_object then null; end;
  begin execute 'alter publication supabase_realtime add table public.navi_visits';   exception when duplicate_object then null; end;
  begin execute 'alter publication supabase_realtime add table public.navi_cycles';   exception when duplicate_object then null; end;
  begin execute 'alter publication supabase_realtime add table public.navi_comments'; exception when duplicate_object then null; end;
end $$;

-- 7) 녹음 파일 Storage 버킷 (public) + 정책
insert into storage.buckets (id, name, public)
values ('voice-notes', 'voice-notes', true)
on conflict (id) do update set public = true;

drop policy if exists voice_notes_read  on storage.objects;
drop policy if exists voice_notes_write on storage.objects;
drop policy if exists voice_notes_del   on storage.objects;

create policy voice_notes_read  on storage.objects for select to anon, authenticated using (bucket_id = 'voice-notes');
create policy voice_notes_write on storage.objects for insert to anon, authenticated with check (bucket_id = 'voice-notes');
create policy voice_notes_del   on storage.objects for delete to anon, authenticated using (bucket_id = 'voice-notes');
