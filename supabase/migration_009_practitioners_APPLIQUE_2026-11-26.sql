-- ============================================================
-- PRATICIENS (dentistes) - presence hebdomadaire affichee sur le Planning
-- sous forme de carres de couleur, independante du suivi des heures des
-- employes (pas de contrat, pas de conges, pas de lissage).
-- ============================================================

create table practitioners (
  id           uuid primary key default uuid_generate_v4(),
  company_id   uuid not null references companies(id) on delete cascade,
  name         text not null,
  initials     text not null default '',  -- affichees dans les carres de presence remplis
  color        text not null,  -- code couleur hex (ex. '#6366f1')
  weekly_days  integer[] not null default '{}',  -- jours habituels, 1=lun .. 6=sam
  active       boolean not null default true,
  sort_order   integer not null default 0,
  created_at   timestamptz not null default now()
);

alter table practitioners enable row level security;

create policy "company members only"
  on practitioners for all
  using (company_id in (select id from companies where auth.uid() = companies.id))
  with check (company_id in (select id from companies where auth.uid() = companies.id));

-- Une ligne par (praticien, date) ou sa presence a ete explicitement
-- renseignee - soit par la generation en masse depuis Administration, soit
-- par une action manuelle dans le Planning. L'ABSENCE d'une ligne pour une
-- date donnee est traitee par l'application comme "absent" (carre a
-- contour) : il n'est donc pas necessaire d'ecrire une ligne pour chaque
-- jour non travaille, seulement quand l'etat a ete explicitement decide.
create table practitioner_presence (
  id              uuid primary key default uuid_generate_v4(),
  company_id      uuid not null references companies(id) on delete cascade,
  practitioner_id uuid not null references practitioners(id) on delete cascade,
  date            date not null,
  present         boolean not null,
  created_at      timestamptz not null default now(),
  unique(practitioner_id, date)
);

create index practitioner_presence_date_idx on practitioner_presence(company_id, date);

alter table practitioner_presence enable row level security;

create policy "company members only"
  on practitioner_presence for all
  using (company_id in (select id from companies where auth.uid() = companies.id))
  with check (company_id in (select id from companies where auth.uid() = companies.id));
