# ER Diagram and Data Model

```mermaid
erDiagram
    AUTH_USERS ||--o| PROFILES : "has profile"
    AUTH_USERS ||--o{ RESOURCES : "creates"
    AUTH_USERS ||--o{ BOOKMARKS : "saves"
    PROFILES ||--o{ REVIEWS : "writes"
    SUBJECTS ||--o{ TOPICS : "contains"
    SUBJECTS ||--o{ RESOURCES : "classifies"
    TOPICS o|--o{ RESOURCES : "optional topic"
    RESOURCES ||--o{ REVIEWS : "receives"
    RESOURCES ||--o{ BOOKMARKS : "is saved"

    PROFILES { uuid id PK,FK; text full_name; text avatar_url; timestamptz created_at; timestamptz updated_at }
    SUBJECTS { bigint id PK; text name; text code UK; integer semester; timestamptz created_at }
    TOPICS { bigint id PK; bigint subject_id FK; text name; timestamptz created_at }
    RESOURCES { bigint id PK; text title; text url; text type; text description; bigint subject_id FK; bigint topic_id FK; uuid created_by FK; timestamptz created_at; timestamptz updated_at }
    REVIEWS { bigint id PK; bigint resource_id FK; uuid user_id FK; integer rating; text comment; timestamptz created_at; timestamptz updated_at }
    BOOKMARKS { bigint id PK; uuid user_id FK; bigint resource_id FK; timestamptz created_at }
```

## Relationships

- Auth user to profile: 1 to zero-or-one; `profiles.id` references `auth.users.id`.
- Subject to topic: 1:M; `topics.subject_id` references `subjects.id`.
- Subject to resource: 1:M; `resources.subject_id` is required.
- Topic to resource: 1:M; `resources.topic_id` is optional.
- Resource to review: 1:M; each review belongs to one resource.
- Profile to review: 1:M; each review user references `profiles.id`.
- User to resource through bookmarks: M:N, implemented by `bookmarks` and unique `(user_id, resource_id)`.
- Auth user to resource creator: 1:M optional; `created_by` references `auth.users.id` and becomes NULL if that user is deleted.

**Important distinction:** `reviews.user_id` references `profiles.id`, while `bookmarks.user_id` and `resources.created_by` reference `auth.users.id`.

**Known limitation:** The schema does not enforce that a resource's `topic_id` belongs to the same subject as its `subject_id`. The application should validate this or the database can be strengthened later.
