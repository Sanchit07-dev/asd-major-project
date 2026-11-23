# NST Learning Hub — Database Implementation

## Project overview
NST Learning Hub is a community-powered platform for students to discover, share, rate, and bookmark academic learning resources.

## Stack
- DBMS: PostgreSQL hosted by Supabase
- Frontend: React + Vite
- Database client: `@supabase/supabase-js`
- Authentication: Supabase Auth
- Authorization: PostgreSQL Row Level Security

## Database objects
| Object | Purpose |
|---|---|
| profiles | Profile details linked to Auth users |
| subjects | Subject name, code, semester |
| topics | Topics belonging to subjects |
| resources | Learning resource metadata and subject/topic links |
| reviews | One rating/comment per user-resource pair |
| bookmarks | Saved user-resource pairs |
| resource_stats | View calculating average rating and review count |
| handle_new_user() | Synchronizes Auth users to profiles |
| on_auth_user_created | Trigger after Auth user insertion |

## Integrity and validation
- `subjects.semester` must be between 1 and 8.
- `resources.type` must be one of video, pdf, article, notes, github, other.
- `reviews.rating` must be between 1 and 5.
- Subject code is unique when non-NULL.
- Topic name is unique within a subject.
- A user can review a resource once.
- A user can bookmark a resource once.
- Foreign keys specify CASCADE or SET NULL behavior in the schema.

## Security
RLS is enabled on all six public tables. Public read policies exist for profiles, subjects, topics, resources, and reviews. User-specific policies restrict profile updates, resource ownership operations, review operations, and bookmark operations. Subjects and topics have no client-side insert policy; trusted database administrators manage them. `resource_stats` uses `security_invoker = true`.

## Performance
Primary keys and unique constraints provide supporting unique indexes. The supplied schema does not define additional explicit indexes on resource filtering columns. Evaluate additional indexes only after examining real query patterns and table sizes.

## Known design consideration
The schema does not enforce that `resources.topic_id` belongs to the same subject as `resources.subject_id`. Validate this in the application or strengthen the database rule in a future revision.

## Final checklist
- [ ] Run sample_data.sql and capture actual rows
- [ ] Execute at least 10 queries from 06_queries.sql
- [ ] Save genuine screenshots in query_outputs/
- [ ] Capture app-to-database integration evidence
- [ ] Verify all deliverables and push the DE folder to GitHub
