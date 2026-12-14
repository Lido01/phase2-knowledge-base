-- Small, realistic starter dataset for local learning and query practice.
-- Password hashes below are placeholders; never use them to authenticate.
BEGIN;

INSERT INTO users (id, username, email, password_hash) VALUES
    (1, 'lidetu', 'lidetu@example.com', 'sample-hash-not-for-authentication-1'),
    (2, 'abebe', 'abebe@example.com', 'sample-hash-not-for-authentication-2'),
    (3, 'sara', 'sara@example.com', 'sample-hash-not-for-authentication-3'),
    (4, 'dawit', 'dawit@example.com', 'sample-hash-not-for-authentication-4'),
    (5, 'hana', 'hana@example.com', 'sample-hash-not-for-authentication-5');

INSERT INTO categories (id, name, slug, description) VALUES
    (1, 'Python', 'python', 'Python language guides and examples.'),
    (2, 'Django', 'django', 'Django application development.'),
    (3, 'PostgreSQL', 'postgresql', 'Relational database and SQL guidance.'),
    (4, 'API Development', 'api-development', 'HTTP APIs, REST, and service design.'),
    (5, 'Software Engineering', 'software-engineering', 'Testing, design, and team practices.');

INSERT INTO tags (id, name, slug) VALUES
    (1, 'Python', 'python'),
    (2, 'Django', 'django'),
    (3, 'PostgreSQL', 'postgresql'),
    (4, 'SQL', 'sql'),
    (5, 'REST API', 'rest-api'),
    (6, 'Authentication', 'authentication'),
    (7, 'Testing', 'testing'),
    (8, 'Backend', 'backend'),
    (9, 'Database Design', 'database-design'),
    (10, 'Performance', 'performance');

INSERT INTO documents
    (id, title, slug, content, author_id, category_id, status) VALUES
    (1, 'Getting Started with Python', 'getting-started-with-python',
     'Install Python, create a virtual environment, and run a first program.',
     1, 1, 'published'),
    (2, 'Python Functions and Modules', 'python-functions-and-modules',
     'Organize reusable Python logic into functions and importable modules.',
     1, 1, 'published'),
    (3, 'Working with Python Collections', 'working-with-python-collections',
     'Choose lists, tuples, sets, and dictionaries for common data tasks.',
     1, 1, 'published'),
    (4, 'Handling Python Exceptions', 'handling-python-exceptions',
     'Raise, catch, and report exceptions without hiding useful errors.',
     1, 1, 'draft'),
    (5, 'Python Type Hints', 'python-type-hints',
     'Use annotations to make Python interfaces easier to understand.',
     1, 1, 'published'),
    (6, 'Writing Maintainable Python Tests', 'writing-maintainable-python-tests',
     'Structure focused tests and fixtures for a Python application.',
     1, 5, 'published'),
    (7, 'Django Models Explained', 'django-models-explained',
     'Represent application data with Django models and relationships.',
     2, 2, 'published'),
    (8, 'Django Migrations Safely', 'django-migrations-safely',
     'Review and apply schema migrations in a repeatable workflow.',
     2, 2, 'published'),
    (9, 'Django Request and Response Flow', 'django-request-response-flow',
     'Follow a request through URL routing, views, and responses.',
     2, 2, 'draft'),
    (10, 'Django Authentication Basics', 'django-authentication-basics',
     'Use Django authentication features and protect private views.',
     2, 2, 'published'),
    (11, 'PostgreSQL Table Design', 'postgresql-table-design',
     'Choose keys, constraints, and relationships for relational tables.',
     3, 3, 'published'),
    (12, 'PostgreSQL Indexing Fundamentals', 'postgresql-indexing-fundamentals',
     'Understand B-tree indexes and when a query can benefit from one.',
     3, 3, 'published'),
    (13, 'Using SQL Joins', 'using-sql-joins',
     'Combine related rows using inner and outer joins.',
     3, 3, 'published'),
    (14, 'Transactions and Constraints', 'transactions-and-constraints',
     'Use transactions and database constraints to protect data integrity.',
     3, 3, 'draft'),
    (15, 'Designing a REST API', 'designing-a-rest-api',
     'Design resource-oriented endpoints and consistent HTTP responses.',
     4, 4, 'published'),
    (16, 'API Error Response Patterns', 'api-error-response-patterns',
     'Return clear, predictable error responses from an API.',
     4, 4, 'published'),
    (17, 'API Authentication Options', 'api-authentication-options',
     'Compare common approaches to authenticating API clients.',
     4, 4, 'published'),
    (18, 'Testing API Endpoints', 'testing-api-endpoints',
     'Test API status codes, response bodies, and validation rules.',
     5, 4, 'published'),
    (19, 'Code Review Checklist', 'code-review-checklist',
     'Review correctness, readability, tests, and maintainability.',
     5, 5, 'published'),
    (20, 'Normalizing a Relational Database', 'normalizing-a-relational-database',
     'Apply normalization to reduce duplication and update anomalies.',
     5, 5, 'published');

INSERT INTO document_tags (document_id, tag_id) VALUES
    (1, 1), (1, 8),
    (2, 1), (2, 8),
    (3, 1),
    (4, 1),
    (5, 1),
    (6, 1), (6, 7),
    (7, 2), (7, 3), (7, 9),
    (8, 2), (8, 3),
    (9, 2), (9, 8),
    (10, 2), (10, 6),
    (11, 3), (11, 4), (11, 9),
    (12, 3), (12, 4), (12, 10),
    (13, 3), (13, 4),
    (14, 3), (14, 4),
    (15, 5), (15, 8),
    (16, 5), (16, 8),
    (17, 5), (17, 6),
    (18, 5), (18, 7),
    (19, 7),
    (20, 3), (20, 4), (20, 9);

-- Keep identity sequences ahead of the explicit sample IDs.
SELECT setval(pg_get_serial_sequence('users', 'id'), (SELECT MAX(id) FROM users), true);
SELECT setval(pg_get_serial_sequence('categories', 'id'), (SELECT MAX(id) FROM categories), true);
SELECT setval(pg_get_serial_sequence('tags', 'id'), (SELECT MAX(id) FROM tags), true);
SELECT setval(pg_get_serial_sequence('documents', 'id'), (SELECT MAX(id) FROM documents), true);

COMMIT;
