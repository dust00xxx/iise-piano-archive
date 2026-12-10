-- 먼저 5211ae3a-13c4-4d98-ae7f-745da12e54e0를 Supabase Authentication > Users의 관리자 UID로 바꾸세요.
create table if not exists public.songs (
  id uuid primary key default gen_random_uuid(),
  title text not null,
  artist text,
  category text not null default '기타',
  youtube_url text,
  notes text,
  score_path text,
  score_name text,
  score_url text,
  created_at timestamptz not null default now()
);

alter table public.songs enable row level security;

-- Data API 권한: 공개 읽기, 로그인 사용자의 쓰기 요청은 RLS 정책으로 제한
grant usage on schema public to anon, authenticated;
grant select on public.songs to anon, authenticated;
grant insert, update, delete on public.songs to authenticated;

drop policy if exists "Public can read songs" on public.songs;
create policy "Public can read songs"
on public.songs for select
to anon, authenticated
using (true);

drop policy if exists "Admin can insert songs" on public.songs;
create policy "Admin can insert songs"
on public.songs for insert
to authenticated
with check (auth.uid() = '5211ae3a-13c4-4d98-ae7f-745da12e54e0'::uuid);

drop policy if exists "Admin can update songs" on public.songs;
create policy "Admin can update songs"
on public.songs for update
to authenticated
using (auth.uid() = '5211ae3a-13c4-4d98-ae7f-745da12e54e0'::uuid)
with check (auth.uid() = '5211ae3a-13c4-4d98-ae7f-745da12e54e0'::uuid);

drop policy if exists "Admin can delete songs" on public.songs;
create policy "Admin can delete songs"
on public.songs for delete
to authenticated
using (auth.uid() = '5211ae3a-13c4-4d98-ae7f-745da12e54e0'::uuid);

-- 공개 읽기 버킷. 업로드/교체/삭제는 지정 관리자만 가능.
insert into storage.buckets (id, name, public)
values ('scores', 'scores', true)
on conflict (id) do update set public = true;

drop policy if exists "Public can read score files" on storage.objects;
create policy "Public can read score files"
on storage.objects for select
to anon, authenticated
using (bucket_id = 'scores');

drop policy if exists "Admin can upload score files" on storage.objects;
create policy "Admin can upload score files"
on storage.objects for insert
to authenticated
with check (
  bucket_id = 'scores'
  and auth.uid() = '5211ae3a-13c4-4d98-ae7f-745da12e54e0'::uuid
);

drop policy if exists "Admin can update score files" on storage.objects;
create policy "Admin can update score files"
on storage.objects for update
to authenticated
using (
  bucket_id = 'scores'
  and auth.uid() = '5211ae3a-13c4-4d98-ae7f-745da12e54e0'::uuid
)
with check (
  bucket_id = 'scores'
  and auth.uid() = '5211ae3a-13c4-4d98-ae7f-745da12e54e0'::uuid
);

drop policy if exists "Admin can delete score files" on storage.objects;
create policy "Admin can delete score files"
on storage.objects for delete
to authenticated
using (
  bucket_id = 'scores'
  and auth.uid() = '5211ae3a-13c4-4d98-ae7f-745da12e54e0'::uuid
);
