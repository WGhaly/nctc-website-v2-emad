-- ============================================================
-- NCTC Website V2 — Supabase Migration 001
-- Creates all core tables
-- Run order: 1 of 3
-- ============================================================

-- Enable UUID generation
create extension if not exists "pgcrypto";


-- ============================================================
-- ENUM TYPES
-- ============================================================

create type technology_status as enum (
  'active',
  'evidence-needed',
  'not-initiated'
);

create type contact_submission_status as enum (
  'new',
  'in-progress',
  'resolved',
  'archived'
);

create type legal_document_type as enum (
  'NDA',
  'IDF',
  'MTA',
  'Licensing Guide'
);


-- ============================================================
-- TABLE: technology_fields
-- Reference table for innovation portfolio field categories
-- ============================================================

create table technology_fields (
  id          uuid primary key default gen_random_uuid(),
  name        text not null unique,
  color_hex   text not null default '#1d4ed8',
  created_at  timestamptz not null default now()
);

comment on table technology_fields is 'Lookup table of research/technology fields (e.g. Biotechnology, Medical Devices).';

insert into technology_fields (name, color_hex) values
  ('Biotechnology',          '#7c3aed'),
  ('Materials Science',      '#0891b2'),
  ('Medical Devices',        '#059669'),
  ('Pharmaceutical Sciences','#db2777'),
  ('Food Science',           '#d97706'),
  ('Agriculture',            '#65a30d'),
  ('Water Technology',       '#0284c7'),
  ('Renewable Energy',       '#16a34a'),
  ('Artificial Intelligence','#6d28d9'),
  ('Electronics',            '#b45309'),
  ('Environmental Science',  '#047857'),
  ('Marine Engineering',     '#1e40af'),
  ('Robotics',               '#7c2d12'),
  ('Creative Industries',    '#be185d'),
  ('Education Technology',   '#1d4ed8'),
  ('Energy',                 '#dc2626'),
  ('Computing',              '#374151');


-- ============================================================
-- TABLE: technologies
-- ASRT-funded innovation portfolio
-- ============================================================

create table technologies (
  id              uuid primary key default gen_random_uuid(),
  priority        integer,                          -- ASRT priority ranking
  title           text        not null,
  inventor        text        not null,
  field           text        not null references technology_fields(name) on update cascade,
  trl_current     smallint    not null check (trl_current between 1 and 9),
  trl_max         smallint    not null default 9,
  mrl_current     smallint    not null check (mrl_current between 1 and 9),
  mrl_max         smallint    not null default 9,
  crl_current     smallint    not null check (crl_current between 1 and 9),
  crl_max         smallint    not null default 9,
  status          technology_status not null default 'evidence-needed',
  highlight       text,                             -- One-line summary shown on portfolio card
  notes           text,                             -- Internal NCTC evaluator notes (not public)
  evidence_link   text,                             -- Google Drive or external evidence folder URL
  evaluation_report_link text,                      -- Link to full evaluation report document
  submission_id   text unique,                      -- Original CSV Submission ID (e.g. "4aB190X")
  respondent_id   text,                             -- Original CSV Respondent ID
  submitted_at    timestamptz,                      -- Original submission timestamp from CSV
  is_featured     boolean     not null default false, -- Show on homepage featured section
  is_published    boolean     not null default false, -- Controls public visibility
  created_at      timestamptz not null default now(),
  updated_at      timestamptz not null default now()
);

comment on table technologies is 'ASRT-funded research inventions assessed for TRL/MRL/CRL. Core of the NCTC innovation portfolio.';
comment on column technologies.is_featured    is 'If true, appears in the FeaturedTechnologiesSection on the homepage.';
comment on column technologies.is_published   is 'If true, appears in the public InnovationPortfolioSection. Set false to hide pending review.';
comment on column technologies.submission_id  is 'Maps back to the original ASRT survey Submission ID from the CSV.';

-- Auto-update updated_at on row change
create or replace function set_updated_at()
returns trigger language plpgsql as $$
begin
  new.updated_at = now();
  return new;
end;
$$;

create trigger technologies_updated_at
  before update on technologies
  for each row execute function set_updated_at();


-- ============================================================
-- TABLE: commercialization_services
-- The 9 NCTC commercialization service offerings
-- ============================================================

create table commercialization_services (
  id          uuid primary key default gen_random_uuid(),
  number      text not null unique,                 -- '01' through '09'
  title       text not null unique,
  tagline     text,
  description text,
  deliverable text,
  audience    text[] not null default '{}',         -- Array of target audience labels
  is_active   boolean not null default true,
  sort_order  smallint not null default 0,
  created_at  timestamptz not null default now(),
  updated_at  timestamptz not null default now()
);

comment on table commercialization_services is 'NCTC service catalogue shown in CommercializationServicesSection.';

create trigger commercialization_services_updated_at
  before update on commercialization_services
  for each row execute function set_updated_at();

insert into commercialization_services (number, title, tagline, description, deliverable, audience, sort_order) values
  ('01', 'Commercialization Pathway Assessment',  'Find the best route to market',
   'Evaluate and compare licensing, spin-off, joint venture, direct market entry, and strategic partnership models. We recommend the optimal route based on your technology''s readiness, IP position, and market dynamics.',
   'Pathway Assessment Report',
   array['Inventors','R&D Teams','TTOs','Startups'], 1),

  ('02', 'IP Valuation',                         'Know what your innovation is worth',
   'Economic valuation of your technology and IP assets using recognized methodologies. We account for market size, IP strength, competitive positioning, and revenue potential to give you a defensible, evidence-based value.',
   'IP Valuation Report',
   array['Inventors','TTOs','Startups','Government Funders'], 2),

  ('03', 'Licensee Identification & Profiling',  'Find the right commercial partner',
   'Research and profile qualified potential licensees across target industries. We assess strategic fit, technical capability, and commercial interest to present you with a shortlist of high-probability partners.',
   'Licensee Profiles Report',
   array['Inventors','TTOs','Corporates'], 3),

  ('04', 'Sales & Marketing Materials',          'Present your innovation professionally',
   'Develop a professional technology brief and licensee pitch deck tailored for targeted outreach and investor presentations. Your invention, articulated for the commercial world.',
   'Technology Brief + Pitch Deck',
   array['Inventors','Startups','TTOs'], 4),

  ('05', 'Licensee Approach & Engagement',       'Open the right commercial doors',
   'Execute targeted outreach to shortlisted licensees, manage communications, present the opportunity, and qualify interest. We build and maintain an active pipeline of engaged commercial partners.',
   'Active Licensee Pipeline',
   array['Inventors','TTOs','Research Institutions'], 5),

  ('06', 'Drafting Licensing Agreement',         'Protect your interests in writing',
   'Prepare a professionally drafted agreement covering scope, exclusivity, royalty structure, sublicensing rights, and key terms. Comprehensive and ready for negotiation.',
   'Licensing Agreement Draft',
   array['Inventors','TTOs','Corporates'], 6),

  ('07', 'Licensing Negotiation',                'Close the deal with confidence',
   'Lead negotiations, coordinate stakeholders, and facilitate agreement toward a signed, commercially sound licensing arrangement. We represent your interests at every stage of the table.',
   'Signed Licensing Arrangement',
   array['Inventors','TTOs','Corporates'], 7),

  ('08', 'Startup & Spin-Off Support',           'Turn research into a venture',
   'Assess the venture opportunity, match to suitable incubator/accelerator programs, and develop an initial business model to support launch. Connected to our VC alliance partners.',
   'Business Model Canvas + Program Match',
   array['Researchers','Startups','University TTOs'], 8),

  ('09', 'Financial & Economic Feasibility Study','Validate commercial viability rigorously',
   'Rigorous financial and economic assessment covering revenue modelling, cost structure, projections, funding gap, and risk analysis — with a clear go/no-go recommendation.',
   'Feasibility Report with Recommendation',
   array['Investors','Government','Corporates','Startups'], 9);


-- ============================================================
-- TABLE: legal_documents
-- Legal Toolbox document templates
-- ============================================================

create table legal_documents (
  id          uuid primary key default gen_random_uuid(),
  type        legal_document_type not null unique,
  stage_label text,                                 -- e.g. 'Stage 1', 'Reference Guide'
  stage_name  text,                                 -- e.g. 'Protecting Confidential Discussions'
  title       text not null,
  acronym     text,
  description text,
  cta_label   text,                                 -- Button text e.g. 'Request NDA Template'
  use_cases   text[] not null default '{}',
  is_active   boolean not null default true,
  sort_order  smallint not null default 0,
  created_at  timestamptz not null default now(),
  updated_at  timestamptz not null default now()
);

comment on table legal_documents is 'Legal toolbox document templates shown in LegalToolboxSection.';

create trigger legal_documents_updated_at
  before update on legal_documents
  for each row execute function set_updated_at();

insert into legal_documents (type, stage_label, stage_name, title, acronym, description, cta_label, use_cases, sort_order) values
  ('NDA', 'Stage 1', 'Protecting Confidential Discussions',
   'Non-Disclosure Agreement', 'NDA',
   'Legally binds parties to confidentiality before sharing sensitive research, IP details, or commercial information. The essential first document for any serious innovation discussion.',
   'Request NDA Template',
   array[
     'Before sharing unpublished research with potential licensees',
     'When entering industry collaboration discussions',
     'Prior to any investor pitch or funding conversation',
     'Between co-inventors or external consultants'
   ], 1),

  ('IDF', 'Stage 2', 'Documenting Your Invention',
   'Invention Disclosure Form', 'IDF',
   'The formal mechanism for inventors to disclose a new invention to their Technology Transfer Office. Captures technical details, IP status, prior disclosures, funding sources, and commercialization potential.',
   'Request IDF Template',
   array[
     'When you''ve created something novel worth protecting',
     'Before filing a patent application',
     'To trigger the institutional IP evaluation process',
     'Required to access NCTC commercialization services'
   ], 2),

  ('MTA', 'Stage 3', 'Governing Research Material Transfers',
   'Material Transfer Agreement', 'MTA',
   'Governs the transfer of tangible research materials between organizations. Defines permitted uses, ownership of derivatives, IP rights, and liability. Critical for preventing unintentional IP loss.',
   'Request MTA Template',
   array[
     'Transferring biological samples, chemicals, or prototypes to collaborators',
     'Receiving materials from industry for joint research',
     'Sharing research tools or reagents with other institutions',
     'Any physical exchange with commercial implications'
   ], 3),

  ('Licensing Guide', 'Reference Guide', 'Understanding the Full Framework',
   'Comprehensive Guide to Licensing Agreements', 'Licensing Guide',
   'An in-depth reference covering the structure, terms, and negotiation of technology licensing agreements. From exclusive vs. non-exclusive rights to royalty structures, field-of-use restrictions, and sublicensing provisions.',
   'Request Licensing Guide',
   array[
     'Understanding your rights as an inventor in a licensing deal',
     'Reference guide for TTO staff structuring agreements',
     'Preparation before entering licensing negotiations',
     'Educating stakeholders on commercialization structures'
   ], 4);


-- ============================================================
-- TABLE: contact_submissions
-- Stores every submission from the Contact Us form
-- ============================================================

create table contact_submissions (
  id              uuid primary key default gen_random_uuid(),
  name            text        not null,
  email           text        not null,
  phone           text,
  organization    text,
  service         text,         -- Selected service (matches commercialization_services.title or 'General Inquiry')
  subject         text,         -- Pre-populated from URL param when coming from a CTA
  message         text        not null,
  -- Source tracking: which CTA triggered this contact
  referrer_url    text,         -- Full URL the user came from (set client-side)
  source_technology_id uuid references technologies(id) on delete set null,
  source_service_id    uuid references commercialization_services(id) on delete set null,
  -- Admin workflow
  status          contact_submission_status not null default 'new',
  admin_notes     text,
  assigned_to     text,
  -- Metadata
  ip_address      inet,
  user_agent      text,
  created_at      timestamptz not null default now(),
  updated_at      timestamptz not null default now()
);

comment on table contact_submissions is 'All contact form submissions from the NCTC website. Each row is one form submission.';
comment on column contact_submissions.service is 'The service selected by the user in the dropdown, or pre-populated via ?service= URL param.';
comment on column contact_submissions.subject is 'Pre-populated from the ?subject= URL param when user clicks a CTA button.';
comment on column contact_submissions.source_technology_id is 'If the inquiry came from a specific technology card, link it here.';
comment on column contact_submissions.source_service_id    is 'If the inquiry came from a specific service card, link it here.';

create trigger contact_submissions_updated_at
  before update on contact_submissions
  for each row execute function set_updated_at();


-- ============================================================
-- TABLE: document_requests
-- Tracks requests for legal documents (NDA, IDF, MTA, Guide)
-- Separate from contact_submissions for cleaner reporting
-- ============================================================

create table document_requests (
  id              uuid primary key default gen_random_uuid(),
  document_type   legal_document_type not null references legal_documents(type) on update cascade,
  name            text        not null,
  email           text        not null,
  organization    text,
  intended_use    text,                             -- Optional: why they need the document
  status          contact_submission_status not null default 'new',
  admin_notes     text,
  ip_address      inet,
  created_at      timestamptz not null default now(),
  updated_at      timestamptz not null default now()
);

comment on table document_requests is 'Requests for Legal Toolbox documents (NDA, IDF, MTA templates, Licensing Guide).';

create trigger document_requests_updated_at
  before update on document_requests
  for each row execute function set_updated_at();


-- ============================================================
-- TABLE: technology_submissions
-- Researchers submitting their own technology for assessment
-- (Triggered by "Submit Your Technology" CTA)
-- ============================================================

create table technology_submissions (
  id                  uuid primary key default gen_random_uuid(),
  inventor_name       text        not null,
  email               text        not null,
  phone               text,
  organization        text,
  technology_title    text        not null,
  field               text,
  description         text,
  ip_status           text,                         -- e.g. 'Patent Filed', 'Trade Secret', 'None'
  funding_source      text,                         -- e.g. 'ASRT', 'Self-Funded', etc.
  evidence_link       text,                         -- Link to any uploaded evidence
  additional_notes    text,
  status              contact_submission_status not null default 'new',
  admin_notes         text,
  assigned_to         text,
  ip_address          inet,
  created_at          timestamptz not null default now(),
  updated_at          timestamptz not null default now()
);

comment on table technology_submissions is 'Researcher self-submissions via the "Submit Your Technology" CTA. Pre-pipeline intake before full ASRT assessment.';

create trigger technology_submissions_updated_at
  before update on technology_submissions
  for each row execute function set_updated_at();
