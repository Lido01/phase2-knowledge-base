-- This index supports category filters and joins from categories to documents.
-- The schema also creates it so a normal setup has the index available.
CREATE INDEX IF NOT EXISTS documents_category_id_idx
    ON documents(category_id);

-- Supporting index for reverse lookups: find documents by tag.
CREATE INDEX IF NOT EXISTS document_tags_tag_id_idx
    ON document_tags(tag_id);
