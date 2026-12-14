-- QUERY: Document count by author
SELECT u.username, COUNT(d.id) AS document_count
FROM users AS u
LEFT JOIN documents AS d
    ON d.author_id = u.id AND d.deleted_at IS NULL
GROUP BY u.id, u.username
ORDER BY document_count DESC, u.username;

-- QUERY: Document count by category
SELECT c.name AS category, COUNT(d.id) AS document_count
FROM categories AS c
LEFT JOIN documents AS d
    ON d.category_id = c.id AND d.deleted_at IS NULL
GROUP BY c.id, c.name
ORDER BY document_count DESC, c.name;

-- QUERY: Most frequently used tags
SELECT t.name AS tag, COUNT(dt.document_id) AS document_count
FROM tags AS t
LEFT JOIN document_tags AS dt ON dt.tag_id = t.id
GROUP BY t.id, t.name
ORDER BY document_count DESC, t.name
LIMIT 10;

-- QUERY: Authors with more than three active documents
SELECT u.username, COUNT(d.id) AS document_count
FROM users AS u
JOIN documents AS d ON d.author_id = u.id
WHERE d.deleted_at IS NULL
GROUP BY u.id, u.username
HAVING COUNT(d.id) > 3
ORDER BY document_count DESC, u.username;

-- QUERY: Published-document volume and average content length by category
SELECT
    c.name AS category,
    COUNT(d.id) AS published_documents,
    COALESCE(ROUND(AVG(CHAR_LENGTH(d.content))::NUMERIC, 1), 0) AS avg_content_characters
FROM categories AS c
LEFT JOIN documents AS d
    ON d.category_id = c.id
    AND d.status = 'published'
    AND d.deleted_at IS NULL
GROUP BY c.id, c.name
ORDER BY published_documents DESC, c.name;
