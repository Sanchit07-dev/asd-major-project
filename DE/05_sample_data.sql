-- The supplied schema already seeds subjects and topics.
-- This file adds two idempotent demonstration resources for CS301.
-- created_by is NULL for SQL-editor-created demo records (no end-user auth.uid()).

INSERT INTO public.resources
(title, url, type, description, subject_id, topic_id, created_by)
SELECT 'Introduction to SQL and Normalization',
       'https://www.postgresql.org/docs/',
       'article',
       'Official PostgreSQL documentation used as a database learning reference.',
       s.id, t.id, NULL
FROM public.subjects s
LEFT JOIN public.topics t
  ON t.subject_id = s.id AND t.name = 'SQL & Normalization'
WHERE s.code = 'CS301'
  AND NOT EXISTS (SELECT 1 FROM public.resources r WHERE r.url = 'https://www.postgresql.org/docs/');

INSERT INTO public.resources
(title, url, type, description, subject_id, topic_id, created_by)
SELECT 'PostgreSQL Tutorial',
       'https://www.postgresql.org/docs/current/tutorial.html',
       'article',
       'A tutorial introducing PostgreSQL SQL features.',
       s.id, t.id, NULL
FROM public.subjects s
LEFT JOIN public.topics t
  ON t.subject_id = s.id AND t.name = 'SQL & Normalization'
WHERE s.code = 'CS301'
  AND NOT EXISTS (SELECT 1 FROM public.resources r WHERE r.url = 'https://www.postgresql.org/docs/current/tutorial.html');

SELECT id, title, type, subject_id, topic_id, created_by
FROM public.resources
WHERE url IN ('https://www.postgresql.org/docs/',
              'https://www.postgresql.org/docs/current/tutorial.html')
ORDER BY id;
