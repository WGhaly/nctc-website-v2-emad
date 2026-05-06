-- ============================================================
-- NCTC Website V2 — Supabase Migration 003
-- Indexes for query performance
-- Run order: 3 of 3
-- ============================================================


-- technologies
create index idx_technologies_field        on technologies (field);
create index idx_technologies_status       on technologies (status);
create index idx_technologies_is_published on technologies (is_published) where is_published = true;
create index idx_technologies_is_featured  on technologies (is_featured)  where is_featured  = true;
create index idx_technologies_priority     on technologies (priority);
create index idx_technologies_submission_id on technologies (submission_id);

-- contact_submissions
create index idx_contact_submissions_email      on contact_submissions (email);
create index idx_contact_submissions_status     on contact_submissions (status);
create index idx_contact_submissions_created_at on contact_submissions (created_at desc);
create index idx_contact_submissions_technology on contact_submissions (source_technology_id) where source_technology_id is not null;
create index idx_contact_submissions_service    on contact_submissions (source_service_id)    where source_service_id    is not null;

-- document_requests
create index idx_document_requests_type       on document_requests (document_type);
create index idx_document_requests_status     on document_requests (status);
create index idx_document_requests_created_at on document_requests (created_at desc);

-- technology_submissions
create index idx_technology_submissions_status     on technology_submissions (status);
create index idx_technology_submissions_created_at on technology_submissions (created_at desc);
create index idx_technology_submissions_email      on technology_submissions (email);
