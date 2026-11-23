# Database/Application Integration

## Architecture

```mermaid
flowchart TD
  A[React + Vite frontend] --> B[Supabase JavaScript client]
  B --> C[Supabase API and Auth]
  C --> D[PostgreSQL database]
  D --> E[Tables, constraints, view, trigger, RLS]
```

The frontend uses `@supabase/supabase-js` to read and write records. Supabase Auth identifies the signed-in user. PostgreSQL constraints enforce valid data, while RLS policies scope user operations using `auth.uid()`.

## Representative application operations

### Read resources
```js
const { data, error } = await supabase
  .from('resource_stats')
  .select('*')
  .order('created_at', { ascending: false });
```

### Filter by subject
```js
const { data, error } = await supabase
  .from('resource_stats')
  .select('*')
  .eq('subject_id', Number(subjectId))
  .order('created_at', { ascending: false });
```

### Upsert a review
```js
const { error } = await supabase
  .from('reviews')
  .upsert(
    {
      resource_id: Number(id),
      user_id: user.id,
      rating,
      comment: comment.trim() || null,
    },
    { onConflict: 'resource_id,user_id' }
  );
```

The unique constraint `unique_resource_user_review` supports the conflict target. The unique constraint `unique_user_resource_bookmark` prevents duplicate bookmarks.

## Trigger behavior

After a row is inserted into `auth.users`, `on_auth_user_created` executes `handle_new_user()`, which inserts or updates the matching `profiles` row using metadata fields `full_name` and `avatar_url`.

## Evidence to capture

Take genuine screenshots showing:
1. Resources loaded in the application.
2. A resource added through the app and visible in `public.resources`.
3. A review submitted through the app and visible in `public.reviews`.
4. A bookmark created through the app and visible in `public.bookmarks`.
5. SQL Editor query and its actual result grid.

Hide personal information in screenshots. Do not present expected or invented output as executed evidence.
