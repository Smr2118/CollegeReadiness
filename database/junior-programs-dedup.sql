-- ── Deduplicate junior_programs + add unique constraint on name ──────────────
-- Run once in Supabase SQL Editor.
-- Keeps the oldest row per name, deletes the rest.

DELETE FROM public.junior_programs
WHERE id NOT IN (
  SELECT MIN(id::text)::uuid
  FROM public.junior_programs
  GROUP BY name
);

-- Prevent future duplicates
ALTER TABLE public.junior_programs
  ADD CONSTRAINT junior_programs_name_unique UNIQUE (name);
