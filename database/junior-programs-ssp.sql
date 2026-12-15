-- ── Summer Science Program (SSP) ─────────────────────────────────────────────
-- Run after junior-programs-dedup.sql (requires unique constraint on name).

INSERT INTO public.junior_programs
  (name, org, category, status, tier, selectivity_label,
   college_impact, college_impact_label, format, cost, duration, grades,
   url, deadline, deadline_date, description, note, note_type, tags, sort_order)
VALUES

('Summer Science Program (SSP)',
 'SSP International (nonprofit, est. 1959)',
 'General STEM', 'open', 1, 'Highly Selective',
 5, 'Transformative', 'In-Person', 'Paid',
 '5 weeks residential (multiple campuses)',
 'Current Juniors only (age 16–18 during program)',
 'https://ssp.org/getting-started/',
 'Applications open January 4, 2027',
 '2027-01-04',
 'One of the oldest and most prestigious residential STEM programs in the US, founded in 1959. Students conduct genuine hands-on research over five weeks, attending lectures from world-class scientists and living on a college campus.
Four research tracks: Astrophysics (requires physics + precalculus), Bacterial Genomics (biology + algebra II), Biochemistry (biology + chemistry), Cell Biology (biology + algebra II).
Cost: $12,200 (covers tuition, room, board, supplies, local transport). Over 50% of participants receive need-based aid — families earning ~$140K or less may qualify for full or partial coverage. Aid does not affect admissions decisions.',
 'Applications open January 4, 2027 at 10 AM ET — submit as early as possible. Juniors only; freshmen, sophomores, and seniors are ineligible. Need-based aid available for 50%+ of participants; apply for aid regardless of income.',
 'deadline',
 ARRAY['SSP','Astrophysics','Genomics','Biochemistry','Cell Biology','Residential','Need-Based Aid','Highly Selective','1959','Nonprofit'],
 28)

ON CONFLICT (name) DO NOTHING;
