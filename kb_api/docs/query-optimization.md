# Query Optimization Results

The two demonstration endpoints return the same document metadata and report
the number of SQL statements used to load it:

| Implementation | Query count | Measured result |
| --- | ---: | --- |
| Without optimization | 16 | 5 documents: one base query, five author lookups, five category lookups, and five tag lookups |
| With optimization | 2 | One query joins each document's author and category; one prefetch query loads all tags |

These are measured by
`DocumentModelTests.test_optimization_endpoints_return_same_documents_with_fewer_queries`
using five documents, one author, one category, and one shared tag. Counts
vary with data and the requested page size. On the 1,000-document sample seed,
the live 50-document endpoints report 151 queries without optimization and 2
with it. The optimized endpoint returns exactly the same document data while
reducing repeated relationship queries.

`select_related()` is suitable for the single-valued author and category
foreign keys because it fetches them with SQL joins. `prefetch_related()` is
used for the many-to-many tags because it fetches them in a separate query and
matches them to documents in Python. Without either optimization, accessing a
related object in a loop can issue extra queries for each document—the
N+1-query problem.

## Debug Toolbar evidence

Run the app with `DJANGO_DEBUG=True`, open both optimization endpoints, and
inspect the SQL panel to review statements, duplicates, and timing. Save
screenshots from your local run in this folder for the GitHub submission. They
are intentionally not fabricated: query timings and toolbar output depend on
the local database and browser session.
