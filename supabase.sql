-- Supabase > SQL Editor'de BİR KEZ çalıştır. Yönetici adını değiştirdiysen 'admin_76' kısmını da değiştir.
create table if not exists kv(k text primary key, v jsonb);
create table if not exists stats(k text primary key, n bigint default 0);
create table if not exists profiles(u text primary key, uid uuid default auth.uid(), ban boolean default false, d date default current_date);
alter table kv enable row level security; alter table stats enable row level security; alter table profiles enable row level security;
create or replace function is_admin() returns boolean language sql stable as $$ select lower(coalesce(auth.jwt()->>'email',''))='admin_76@dramapall.app' $$;
create policy "kv oku" on kv for select using (true);
create policy "kv yaz" on kv for all using (is_admin()) with check (is_admin());
create policy "stats oku" on stats for select using (true);
create policy "profil oku" on profiles for select using (uid=auth.uid() or is_admin());
create policy "profil ekle" on profiles for insert with check (uid=auth.uid());
create policy "profil guncelle" on profiles for update using (is_admin());
create policy "profil sil" on profiles for delete using (is_admin());
create or replace function inc_stat(key text) returns void language plpgsql security definer set search_path=public as $$ begin if key ~ '^(v_total|v_uniq|d_[0-9]{4}-[0-9]{2}-[0-9]{2}|w_[0-9]{1,16})$' then insert into stats(k,n) values(key,1) on conflict(k) do update set n=stats.n+1; end if; end $$;
create or replace function user_count() returns bigint language sql security definer set search_path=public as $$ select count(*) from profiles $$;
grant execute on function inc_stat(text), user_count() to anon, authenticated;
