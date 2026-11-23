-- Q1: Subjects by semester
SELECT id, name, code, semester FROM public.subjects ORDER BY semester, name;

-- Q2: Topics for Database Management Systems
SELECT t.id, t.name FROM public.topics t
JOIN public.subjects s ON s.id = t.subject_id
WHERE s.code = 'CS301' ORDER BY t.name;

-- Q3: Resources with subject and optional topic
SELECT r.id, r.title, r.type, s.name AS subject, t.name AS topic
FROM public.resources r
JOIN public.subjects s ON s.id = r.subject_id
LEFT JOIN public.topics t ON t.id = r.topic_id
ORDER BY r.created_at DESC;

-- Q4: Filter by resource type
SELECT id, title, url FROM public.resources
WHERE type = 'article' ORDER BY title;

-- Q5: Keyword search
SELECT id, title, description FROM public.resources
WHERE title ILIKE '%SQL%' OR COALESCE(description, '') ILIKE '%SQL%'
ORDER BY title;

-- Q6: Resource count per subject, including zero
SELECT s.name, COUNT(r.id) AS resource_count
FROM public.subjects s LEFT JOIN public.resources r ON r.subject_id = s.id
GROUP BY s.id, s.name ORDER BY resource_count DESC, s.name;

-- Q7: Subjects with at least one resource (GROUP BY + HAVING)
SELECT s.name, COUNT(r.id) AS resource_count
FROM public.subjects s JOIN public.resources r ON r.subject_id = s.id
GROUP BY s.id, s.name HAVING COUNT(r.id) >= 1
ORDER BY resource_count DESC;

-- Q8: Average rating and review count (project view)
SELECT id, title, avg_rating, review_count
FROM public.resource_stats ORDER BY avg_rating DESC, review_count DESC;

-- Q9: Resources with average rating >= 4
SELECT id, title, avg_rating, review_count
FROM public.resource_stats WHERE avg_rating >= 4 ORDER BY avg_rating DESC;

-- Q10: Resources with no reviews (NOT EXISTS subquery)
SELECT r.id, r.title FROM public.resources r
WHERE NOT EXISTS (SELECT 1 FROM public.reviews rv WHERE rv.resource_id = r.id);

-- Q11: Bookmark count per resource
SELECT r.id, r.title, COUNT(b.id) AS bookmark_count
FROM public.resources r LEFT JOIN public.bookmarks b ON b.resource_id = r.id
GROUP BY r.id, r.title ORDER BY bookmark_count DESC, r.title;

-- Q12: INSERT demo resource only if URL is not already present
INSERT INTO public.resources (title, url, type, description, subject_id, topic_id, created_by)
SELECT 'SQL Query Practice Resource',
       'https://www.postgresql.org/docs/current/using-explain.html',
       'article', 'Demonstration resource for an INSERT operation.',
       s.id, t.id, auth.uid()
FROM public.subjects s
LEFT JOIN public.topics t ON t.subject_id = s.id AND t.name = 'SQL & Normalization'
WHERE s.code = 'CS301'
AND NOT EXISTS (SELECT 1 FROM public.resources r
                WHERE r.url = 'https://www.postgresql.org/docs/current/using-explain.html')
RETURNING id, title, type;

-- Q13: UPDATE only the dedicated demonstration row
UPDATE public.resources
SET description = 'Updated description for the SQL practice demonstration.',
    updated_at = now()
WHERE url = 'https://www.postgresql.org/docs/current/using-explain.html'
RETURNING id, title, description;

-- Q14: Safe DELETE demonstration; ROLLBACK restores the row
BEGIN;
DELETE FROM public.resources
WHERE url = 'https://www.postgresql.org/docs/current/using-explain.html'
RETURNING id, title, url;
ROLLBACK;
