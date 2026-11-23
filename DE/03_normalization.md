# Normalization Report

## Functional dependencies

- `profiles.id -> full_name, avatar_url, created_at, updated_at`
- `subjects.id -> name, code, semester, created_at`
- `subjects.code -> id, name, semester, created_at` when code is non-NULL
- `topics.id -> subject_id, name, created_at`
- `(topics.subject_id, topics.name) -> topics.id, created_at`
- `resources.id -> title, url, type, description, subject_id, topic_id, created_by, created_at, updated_at`
- `reviews.id -> resource_id, user_id, rating, comment, created_at, updated_at`
- `(reviews.resource_id, reviews.user_id) -> rating, comment, created_at, updated_at`
- `bookmarks.id -> user_id, resource_id, created_at`
- `(bookmarks.user_id, bookmarks.resource_id) -> created_at`

## 1NF
Each table stores one entity/relationship per row and uses separate columns for attributes. Reviews and bookmarks are separate rows rather than repeating lists embedded in resources.

## 2NF
Each table has a single-column primary key (`id`, or `profiles.id`), so non-key attributes do not depend on only part of a composite primary key. Unique pair constraints on reviews and bookmarks prevent duplicate user-resource pairs.

## 3NF
Facts about different entities are stored separately: subject details in `subjects`, topic details in `topics`, resource details in `resources`, profile details in `profiles`, review details in `reviews`, and saved-resource relationships in `bookmarks`. Subject/topic/profile names are not redundantly repeated in each resource/review row.

## Anomalies reduced
- Update: change a subject name once in `subjects`.
- Insertion: subjects/topics can exist without resources.
- Deletion: deleting a bookmark or review does not delete its resource.

`resource_stats` is a view that calculates average rating and review count from `resources` and `reviews`, rather than storing duplicated aggregate values. This assessment describes the supplied schema and its stated constraints.
