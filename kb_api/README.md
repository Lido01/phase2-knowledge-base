# Knowledge Base API — Week 2

A Django project demonstrating models, PostgreSQL, migrations, admin, ORM
queries, repeatable sample data, and the N+1 query problem.

## What is included?

- `config/`: project settings and URL routing.
- `documents/`: Category, Tag, and Document models; admin; query demos; ORM
  practice; tests; and a sample-data management command.
- PostgreSQL credentials and Django's secret key are read from environment
  variables (normally loaded from a local `.env` file).
- Django Debug Toolbar is enabled for local development when `DJANGO_DEBUG=True`.

The project is an MVT application: models hold data and relationships, views
select and prepare data, and templates render HTML. The optimization examples
return JSON so their query counts and results are easy to compare.

## Setup (Windows PowerShell)

Install PostgreSQL and create the database and role as needed:

```sql
CREATE DATABASE knowledge_base;
```

From `kb_api/`, create and activate an environment, install dependencies, and
copy the example configuration:

```powershell
py -m venv .venv
.\.venv\Scripts\Activate.ps1
python -m pip install -r requirements.txt
Copy-Item .env.example .env
```

Edit `.env` with your local PostgreSQL username/password and replace
`DJANGO_SECRET_KEY` with a private random value. Do not commit `.env`.

## Migrations and admin

```powershell
python manage.py check
python manage.py makemigrations
python manage.py sqlmigrate documents 0001
python manage.py migrate
python manage.py showmigrations
python manage.py createsuperuser
python manage.py runserver
```

Open `http://127.0.0.1:8000/admin/` to manage categories, tags, and documents.
`makemigrations` writes model changes into migration files; `sqlmigrate`
prints the SQL Django plans to execute; `migrate` applies pending migrations;
and `showmigrations` lists applied and pending migrations. Inspect the SQL
before applying changes to understand the created tables, constraints, and
relationships. Confirm the tables in PostgreSQL with
`\dt` inside `psql knowledge_base`.

## Sample data

After applying migrations, seed at least 1,000 documents along with five
categories, ten tags, and five usable author records:

```powershell
python manage.py seed_documents
```

Existing first-five user accounts are reused. The command creates demo
accounts with unusable passwords only when fewer than five users exist. It can
be run again safely for the same sample document range. To seed another
amount, use `python manage.py seed_documents --count 250`.

## ORM examples

Open the examples from the `kb_api/` directory:

```powershell
python manage.py shell -c "exec(open('documents/orm_practice.py').read())"
```

The `queries` dictionary includes every requested filter, sort, search,
aggregate, and annotation. QuerySets are lazy: they normally hit the database
when evaluated (for example by iteration, `list()`, `count()`, or rendering).
`increment_document_views(document_id)` uses an `F()` expression to increment
views in the database without a read-modify-write race.

## Query optimization and Debug Toolbar

Compare these endpoints:

- `/documents/optimization/unoptimized/`
- `/documents/optimization/optimized/`

Both return the same first 50 documents and include `query_count`. The
unoptimized version accesses each document's author, optional category, and
tags separately. The optimized version uses `select_related()` for author and
category (single-valued relationships) and `prefetch_related()` for tags
(many-to-many). With five documents, one author, one category, and one shared
tag, the focused test measures 16 queries without optimization and 2 with it.
On the seeded database, the 50-document pages report 151 and 2 queries,
respectively. Counts vary with the number of documents and relationship data.

With `DJANGO_DEBUG=True`, visit the endpoints in a browser to see the Debug
Toolbar. Open its SQL panel to review statements, duplicates, and timings.
Capture screenshots locally for submission; add them under `docs/screenshots/`
if your repository submission requires image evidence. The toolbar is disabled
when debug mode is off.

Run the focused tests with:

```powershell
python manage.py test documents
```

## Environment safety

The root `.gitignore` excludes `.env`, Python environments, bytecode, and the
local SQLite database. This project uses PostgreSQL by default; SQLite is not
silently substituted if PostgreSQL configuration is missing.
