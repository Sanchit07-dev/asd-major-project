# Database Selection — NST Learning Hub

**Selected DBMS: PostgreSQL through Supabase.**

NST Learning Hub stores structured, related data: profiles, subjects, topics, resources, reviews, and bookmarks. PostgreSQL is appropriate because the project uses relational links, foreign keys, unique/check constraints, joins, aggregate queries, and transaction-safe operations.

Supabase provides hosted PostgreSQL, Auth, and the JavaScript client. The React/Vite application uses `@supabase/supabase-js`; PostgreSQL stores the records and enforces constraints, while Row Level Security (RLS) applies user-level access rules.

A relational design is a natural fit because resources belong to subjects, topics belong to subjects, and reviews/bookmarks associate users with resources. This is a design justification, not a claim that document databases cannot implement such features.
