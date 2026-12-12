
-- Insert a user sample
INSERT INTO users (username, email, password_hash)
VALUES
('lidetu', 'lidetu@example.com', 'demo_hash_1'),
('abebe', 'abebe@example.com', 'demo_hash_2'),
('sara', 'sara@example.com', 'demo_hash_3'),
('dawit', 'dawit@example.com', 'demo_hash_4'),
('hana', 'hana@example.com', 'demo_hash_5');

-- Insert categories
INSERT INTO categories (name, slug, description)
VALUES
('Python', 'python', 'Python programming tutorials'),
('Django', 'django', 'Django development documentation'),
('PostgreSQL', 'postgresql', 'Database documentation'),
('API Development', 'api-development', 'API design and development'),
('Software Engineering', 'software-engineering', 'Engineering principles');

-- Insert tags
INSERT INTO tags (name, slug)
VALUES
('Python', 'python'),
('Django', 'django'),
('FastAPI', 'fastapi'),
('PostgreSQL', 'postgresql'),
('SQL', 'sql'),
('REST API', 'rest-api'),
('Authentication', 'authentication'),
('Testing', 'testing'),
('Backend', 'backend'),
('Database Design', 'database-design');

-- Insert documents
INSERT INTO documents (title, slug, content, author_id, category_id, status)  
VALUES
('Getting Started with Python', 'getting-started-with-python', 'This document provides an introduction to Python programming.', 1, 1, 'published'),
('Django Models Explained', 'django-models-explained', 'This document explains how to work with Django models.', 2, 2, 'published'),
('PostgreSQL Indexing Techniques', 'postgresql-indexing-techniques', 'This document covers various indexing techniques in PostgreSQL.', 3, 3, 'draft'),
('Building REST APIs with FastAPI', 'building-rest-apis-with-fastapi', 'This document guides you through building REST APIs using FastAPI.', 4, 4, 'published'),
('Best Practices in Software Engineering', 'best-practices-in-software-engineering', 'This document discusses best practices in software engineering.', 5, 5, 'archived');
