-- Croquette & Macadam — l'administrateur a les mêmes droits que le président
-- À exécuter UNE SEULE FOIS dans Supabase > SQL Editor > New query > Run.
-- On AJOUTE des règles pour l'administrateur sur les fiches bénéficiaires (le reste lui est déjà ouvert).
-- Les règles existantes du président ne changent pas. Peut être relancé sans risque.

drop policy if exists fiches_admin_insert on public.fiches;
create policy fiches_admin_insert on public.fiches
  for insert to authenticated
  with check (public.my_role() = 'admin');

drop policy if exists fiches_admin_update on public.fiches;
create policy fiches_admin_update on public.fiches
  for update to authenticated
  using (public.my_role() = 'admin')
  with check (public.my_role() = 'admin');

drop policy if exists fiches_admin_delete on public.fiches;
create policy fiches_admin_delete on public.fiches
  for delete to authenticated
  using (public.my_role() = 'admin');
