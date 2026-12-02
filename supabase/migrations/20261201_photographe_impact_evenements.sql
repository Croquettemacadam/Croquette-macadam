-- Croquette & Macadam — le photographe peut aussi gérer le bilan de l'impact et les événements du calendrier
-- À exécuter UNE SEULE FOIS dans Supabase > SQL Editor > New query > Run.
-- On AJOUTE des règles pour le photographe : celles du président et des administrateurs ne changent pas.

-- 1. Bilan de l'impact (ajout et correction de bilans)
drop policy if exists impact_reports_photographe_insert on public.impact_reports;
create policy impact_reports_photographe_insert on public.impact_reports
  for insert to authenticated
  with check (public.my_role() = 'photographe');

drop policy if exists impact_reports_photographe_update on public.impact_reports;
create policy impact_reports_photographe_update on public.impact_reports
  for update to authenticated
  using (public.my_role() = 'photographe')
  with check (public.my_role() = 'photographe');

-- 2. Événements du calendrier (création et suppression)
drop policy if exists events_photographe_write on public.events;
create policy events_photographe_write on public.events
  for all to authenticated
  using (public.my_role() = 'photographe')
  with check (public.my_role() = 'photographe');
