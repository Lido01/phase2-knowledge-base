# Index analysis

## Question

The project tests a category filter, a common operation when listing documents
inside a category:

```sql
EXPLAIN (ANALYZE, BUFFERS)
SELECT id, title
FROM documents
WHERE category_id = 1
  AND deleted_at IS NULL;
```

## Compare the plans on your database

Run these commands from the `week-1-knowledge-base` directory in `psql`, after
loading the schema and sample data. The first plan is the baseline; the second
is measured after adding the index.

```sql
DROP INDEX IF EXISTS documents_category_id_idx;
ANALYZE documents;
EXPLAIN (ANALYZE, BUFFERS)
SELECT id, title FROM documents
WHERE category_id = 1 AND deleted_at IS NULL;

\i database/indexes.sql
ANALYZE documents;
EXPLAIN (ANALYZE, BUFFERS)
SELECT id, title FROM documents
WHERE category_id = 1 AND deleted_at IS NULL;
```

Save both outputs in your project notes or pull request. `ANALYZE` refreshes
table statistics so the planner can make an informed choice. PostgreSQL may
still choose a sequential scan for this project's 20-row sample: reading a
small table directly can be cheaper than using an index. That is expected and
does not prove an index helps this tiny dataset. On a larger table, compare the
actual plan, execution time, and buffer reads; an index scan is useful only
when it improves the measured workload.

## Why these indexes exist

- `documents_category_id_idx` supports category filters and category-to-document
  joins. Foreign-key declarations do not automatically index the referencing
  column in PostgreSQL.
- `document_tags_tag_id_idx` supports reverse tag lookups; the junction table's
  primary key already supports lookups by `document_id`.
- `documents_author_id_idx` is created in `schema.sql` for author filters and
  author-to-document joins.

## Report your observed result

Record the actual `Seq Scan` or `Index Scan` chosen by your PostgreSQL version,
plus the execution time and buffer figures from both runs. Plans vary with
PostgreSQL version, statistics, data volume, and hardware; this project does
not claim an unmeasured speedup.
