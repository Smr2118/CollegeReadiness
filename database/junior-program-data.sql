-- ============================================================
-- junior_program_data — per-family interest + notes for junior programs
-- Run this in Supabase SQL Editor
-- ============================================================

CREATE TABLE IF NOT EXISTS public.junior_program_data (
  id           UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  family_id    TEXT NOT NULL REFERENCES public.families(id) ON DELETE CASCADE,
  program_name TEXT NOT NULL,
  interest     TEXT,
  note         TEXT,
  updated_at   TIMESTAMPTZ DEFAULT NOW(),
  UNIQUE (family_id, program_name)
);

ALTER TABLE public.junior_program_data ENABLE ROW LEVEL SECURITY;

CREATE POLICY "jpd_select" ON public.junior_program_data FOR SELECT TO authenticated
  USING (family_id = public.get_my_family_id());

CREATE POLICY "jpd_insert" ON public.junior_program_data FOR INSERT TO authenticated
  WITH CHECK (family_id = public.get_my_family_id());

CREATE POLICY "jpd_update" ON public.junior_program_data FOR UPDATE TO authenticated
  USING     (family_id = public.get_my_family_id())
  WITH CHECK (family_id = public.get_my_family_id());

CREATE POLICY "jpd_delete" ON public.junior_program_data FOR DELETE TO authenticated
  USING (family_id = public.get_my_family_id());
