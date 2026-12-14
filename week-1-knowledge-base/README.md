# Week 1: Knowledge Base Database

Build the PostgreSQL data layer for a Knowledge Base / Support Docs API using
raw SQL. This is the first capstone layer; later weeks can connect it to Django
and expose it through a REST API.

## Learning goals

- Model relational data and explain the ERD's keys and cardinalities.
- Create normalized tables with primary keys, foreign keys, and constraints.
- Load realistic sample records and use joins and aggregate SQL queries.
- Compare PostgreSQL execution plans before and after adding useful indexes.
- Connect Python to PostgreSQL using local environment configuration.

## Project layout

```text
week-1-knowledge-base/
├── database/
│   ├── schema.sql          # Tables, constraints, indexes, updated_at trigger
│   ├── seed.sql            # 5 users, 5 categories, 10 tags, 20 documents
│   ├── queries.sql         # Five labeled analytical queries
│   └── indexes.sql         # Indexes for category and tag lookups
├── docs/
│   ├── erd.png             # Rendered entity relationship diagram
│   ├── erd.mmd             # Editable Mermaid source for the ERD
│   └── index-analysis.md   # Reproducible before/after EXPLAIN steps
├── scripts/
│   └── connect_db.py       # Runs and prints the analytical queries
├── .env.example
├── .gitignore
├── requirements.txt
└── README.md
```

## Database design

![Knowledge Base entity relationship diagram](docs/erd.png)

| Table | Purpose and key relationships |
| --- | --- |
| `users` | Authors documents; unique username and email. |
| `categories` | Classifies documents; each category can contain many documents. |
| `documents` | Belongs to one author and one category; supports draft, published, and archived states. |
| `tags` | Reusable labels for documents. |
| `document_tags` | Composite primary key joins documents and tags, implementing their many-to-many relationship. |

The schema is designed for 3NF: each entity has its own table, document
authors and categories are represented by foreign keys rather than copied
names, and tag assignments live in the junction table. Each non-key column
describes its table's key; there are no repeating tag columns or duplicated
category/tag descriptions on documents.

All tables use primary keys. Required values are `NOT NULL`; usernames, emails,
names, and slugs are unique; `CHECK` constraints reject blank values and
invalid document statuses. Foreign keys protect references. Deleting a user or
category with existing documents is restricted; deleting a document or tag
cascades its junction rows.

`documents.deleted_at` is an optional soft-delete marker. The database trigger
updates `updated_at` on document changes (stretch task).

## Setup

Requirements: PostgreSQL 12 or later and Python 3.9 or later.

1. Create a database:

   ```sql
   CREATE DATABASE knowledge_base;
   ```

   For example, open `psql -U postgres` and run the SQL above, then exit with
   `\q`.

2. From this project directory, create and activate a virtual environment:

   ```powershell
   # Windows PowerShell
   py -m venv .venv
   .\.venv\Scripts\Activate.ps1
   ```

   ```bash
   # macOS / Linux
   python3 -m venv .venv
   source .venv/bin/activate
   ```

3. Install dependencies and prepare local configuration:

   ```shell
   python -m pip install -r requirements.txt
   ```

   Copy `.env.example` to `.env`, then set the database name, user, password,
   host, and port for your local PostgreSQL instance:

   ```powershell
   # Windows PowerShell
   Copy-Item .env.example .env
   ```

   ```bash
   # macOS / Linux
   cp .env.example .env
   ```

   Never commit `.env` or real database credentials.

4. Create the tables, indexes, and timestamp trigger, then load the sample data:

   ```shell
   psql -v ON_ERROR_STOP=1 -U postgres -d knowledge_base -f database/schema.sql
   psql -v ON_ERROR_STOP=1 -U postgres -d knowledge_base -f database/seed.sql
   ```

   Replace `postgres` with your PostgreSQL role if needed. The seed uses
   deterministic IDs and placeholder password hashes for learning only; it
   must not be used for authentication.

## Run the SQL analysis

Run all five queries in `database/queries.sql` with:

```shell
psql -U postgres -d knowledge_base -f database/queries.sql
```

The queries report document counts per author, counts per category, the most
used tags, authors with more than three documents (`HAVING`), and published
document volume plus average content length by category. `LEFT JOIN` keeps
empty categories and tags visible in the results.

## Run the Python connector

With the virtual environment active and `.env` configured:

```shell
python scripts/connect_db.py
```

The script loads each labeled query, connects with `psycopg2`, prints column
headers and results, reports missing configuration or database errors, and
closes the connection when it finishes.

## Index investigation

The schema adds indexes for document authors, document categories, and
document-to-tag reverse lookups. The category index supports the filter used in
the [index analysis guide](docs/index-analysis.md).

Compare `EXPLAIN (ANALYZE, BUFFERS)` for the category filter before and after
`database/indexes.sql`, refreshing statistics with `ANALYZE documents` each
time. On the included 20-document sample, PostgreSQL may correctly choose a
sequential scan even after the index is added. Do not report a speedup unless
your measured plan supports it. Record the actual plan, time, and buffer
results in the pull request; they depend on database version and data size.

## Acceptance checklist

- [ ] ERD shows all five tables, fields, key types, and relationships.
- [ ] Schema runs on a fresh PostgreSQL database and satisfies 3NF.
- [ ] Seed contains at least 5 users, 5 categories, 10 tags, and 20 documents.
- [ ] All five analytical queries run; at least one uses `GROUP BY ... HAVING`.
- [ ] Index choice and real before/after `EXPLAIN` results are explained.
- [ ] Python connects using local `.env` settings and prints query results.
- [ ] Pull request includes a clear summary, ERD, query summary, and index analysis.

## Submission

Open a pull request with a descriptive title and include the ERD, a summary of
the analytical queries, your observed index comparison, and the setup command
sequence. Be prepared to explain every table, relationship, and index.
