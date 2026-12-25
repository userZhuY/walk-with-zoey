-- walk with Zoey · "leave a note" wall
-- Run this whole file once in Supabase → SQL Editor → New query → Run.
-- Safe to re-run: table/policies/seeds are all idempotent.

-- 1) Table: exactly the four columns the page uses.
create table if not exists public.notes (
  id bigint generated always as identity primary key,
  nickname text not null default 'anonymous'
    check (char_length(btrim(nickname)) between 1 and 40),
  message text not null
    check (char_length(btrim(message)) between 1 and 200),
  created_at timestamptz not null default now()
);

-- 2) Row level security: visitors may read and insert only.
alter table public.notes enable row level security;

grant select, insert on table public.notes to anon, authenticated;
grant usage, select on sequence public.notes_id_seq to anon, authenticated;
revoke update, delete, truncate on table public.notes from anon, authenticated;

drop policy if exists "notes are readable by everyone" on public.notes;
create policy "notes are readable by everyone"
  on public.notes for select
  to anon, authenticated
  using (true);

drop policy if exists "anyone can pin a clean note" on public.notes;
create policy "anyone can pin a clean note"
  on public.notes for insert
  to anon, authenticated
  with check (
    char_length(btrim(message)) between 1 and 200
    and char_length(btrim(nickname)) between 1 and 40
    and message !~* '(https?://|www\.|t\.me/|weixin|wxid|加微信|加微|加v|代购|刷单|兼职|博彩|赌博|棋牌|贷款|色情|约炮|免费领|点击领取)'
    and nickname !~* '(https?://|www\.|t\.me/)'
  );

-- No UPDATE or DELETE policy exists on purpose: the anon key cannot edit or remove notes.

-- 3) Two seeded notes (Zoey on top, Jacky Zhu with 12.25 date underneath).
insert into public.notes (nickname, message, created_at)
select 'Zoey', 'hi, leave a little note for Zoey :)', timestamptz '2026-12-25 20:00:00+08'
where not exists (
  select 1 from public.notes
  where nickname = 'Zoey' and message = 'hi, leave a little note for Zoey :)'
);

insert into public.notes (nickname, message, created_at)
select 'Jacky Zhu', 'Merry Xmas, Zoey', timestamptz '2026-12-25 19:00:00+08'
where not exists (
  select 1 from public.notes
  where nickname = 'Jacky Zhu' and message = 'Merry Xmas, Zoey'
);

-- Quick sanity check after running:
-- select * from public.notes order by created_at desc;
