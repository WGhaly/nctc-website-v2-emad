-- ============================================================
-- NCTC Website V2 — Supabase Migration 002
-- Row Level Security (RLS) policies
-- Run order: 2 of 3
-- ============================================================
-- Strategy:
--   • Public (anon) role: read-only on published content,
--     insert-only on forms (contact, document requests, tech submissions)
--   • Authenticated role (admin): full access to everything
-- ============================================================


-- ============================================================
-- technology_fields — public read
-- ============================================================

alter table technology_fields enable row level security;

create policy "Public can read technology fields"
  on technology_fields for select
  to anon, authenticated
  using (true);

create policy "Admins can manage technology fields"
  on technology_fields for all
  to authenticated
  using (true)
  with check (true);


-- ============================================================
-- technologies — public read only published rows
-- ============================================================

alter table technologies enable row level security;

create policy "Public can read published technologies"
  on technologies for select
  to anon
  using (is_published = true);

create policy "Admins have full access to technologies"
  on technologies for all
  to authenticated
  using (true)
  with check (true);


-- ============================================================
-- commercialization_services — public read
-- ============================================================

alter table commercialization_services enable row level security;

create policy "Public can read active services"
  on commercialization_services for select
  to anon, authenticated
  using (is_active = true);

create policy "Admins can manage services"
  on commercialization_services for all
  to authenticated
  using (true)
  with check (true);


-- ============================================================
-- legal_documents — public read
-- ============================================================

alter table legal_documents enable row level security;

create policy "Public can read active legal documents"
  on legal_documents for select
  to anon, authenticated
  using (is_active = true);

create policy "Admins can manage legal documents"
  on legal_documents for all
  to authenticated
  using (true)
  with check (true);


-- ============================================================
-- contact_submissions — insert only for public, full for admins
-- ============================================================

alter table contact_submissions enable row level security;

create policy "Anyone can submit a contact form"
  on contact_submissions for insert
  to anon, authenticated
  with check (true);

-- Public users cannot read submissions (privacy)
create policy "Admins can read all contact submissions"
  on contact_submissions for select
  to authenticated
  using (true);

create policy "Admins can update contact submissions"
  on contact_submissions for update
  to authenticated
  using (true)
  with check (true);

create policy "Admins can delete contact submissions"
  on contact_submissions for delete
  to authenticated
  using (true);


-- ============================================================
-- document_requests — insert only for public, full for admins
-- ============================================================

alter table document_requests enable row level security;

create policy "Anyone can request a document"
  on document_requests for insert
  to anon, authenticated
  with check (true);

create policy "Admins can read all document requests"
  on document_requests for select
  to authenticated
  using (true);

create policy "Admins can update document requests"
  on document_requests for update
  to authenticated
  using (true)
  with check (true);

create policy "Admins can delete document requests"
  on document_requests for delete
  to authenticated
  using (true);


-- ============================================================
-- technology_submissions — insert only for public, full for admins
-- ============================================================

alter table technology_submissions enable row level security;

create policy "Anyone can submit a technology"
  on technology_submissions for insert
  to anon, authenticated
  with check (true);

create policy "Admins can read all technology submissions"
  on technology_submissions for select
  to authenticated
  using (true);

create policy "Admins can update technology submissions"
  on technology_submissions for update
  to authenticated
  using (true)
  with check (true);

create policy "Admins can delete technology submissions"
  on technology_submissions for delete
  to authenticated
  using (true);
