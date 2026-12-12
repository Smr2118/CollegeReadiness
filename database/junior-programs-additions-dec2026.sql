-- ── Junior Programs additions — December 2026 ────────────────────────────────
-- Adds: Penn ESAP Robotics, JHU EEI (×2), Embry-Riddle (×3), Notre Dame IEP
-- NOTE: NASA SEES is already in the list as entry #16 (deadline ~Feb 24, 2027).
-- Run AFTER junior-programs-tier3-2027.sql. Requires unique constraint on name
-- (run junior-programs-dedup.sql first if you haven't already).

INSERT INTO public.junior_programs
  (name, org, category, status, tier, selectivity_label,
   college_impact, college_impact_label, format, cost, duration, grades,
   url, deadline, deadline_date, description, note, note_type, tags, sort_order)
VALUES

-- 21 — Penn ESAP Robotics (2027 dates not posted yet)
('Penn Engineering Summer Academy (ESAP) — Robotics',
 'University of Pennsylvania School of Engineering',
 'Computer Science & Engineering', 'nextyear', 2, 'Competitive (~20–30%)',
 3, 'High', 'In-Person', 'Paid',
 '2–3 weeks residential (2027 dates TBD)',
 'Rising 9th–12th Graders',
 'https://www.engineering.upenn.edu/esap/',
 '2027 dates not yet posted — monitor website',
 NULL,
 'Penn Engineering Summer Academy (ESAP) is a selective residential program at the University of Pennsylvania. The Robotics track covers mechanical design, sensor integration, programming, and autonomous systems.
Students work in teams on design challenges guided by Penn faculty and graduate student mentors.
Strong brand value from UPenn affiliation. Historically costs ~$5,000–$6,000 for the residential option.',
 '2027 application not yet posted. Monitor https://www.engineering.upenn.edu/esap/ — typically opens in January. Apply as soon as it goes live; spots fill quickly.',
 'nextyear',
 ARRAY['Penn','UPenn','Robotics','Residential','Paid','Engineering','Autonomous Systems','Design'],
 21),

-- 22 — JHU Engineering Innovation main course (rolling, ~early April)
('Johns Hopkins Engineering Innovation (EEI)',
 'Johns Hopkins University — Whiting School of Engineering',
 'Computer Science & Engineering', 'open', 3, 'Moderately Competitive',
 3, 'High', 'In-Person', 'Paid',
 '3 weeks (multiple campus locations + online option)',
 'Rising 10th–12th Graders',
 'https://ei.jhu.edu/',
 'Rolling (~early April 2027)',
 '2027-04-01',
 'Johns Hopkins'' flagship pre-college engineering program. Students learn the engineering design process by tackling an open-ended challenge — circuits, structures, programming, or fluid systems — over 3 weeks. Offered at JHU Baltimore and partner campuses nationwide.
Culminates in a design showcase. Cost: ~$3,500–$4,000 depending on location. Need-based aid available.
Rolling admissions — apply early for location and track preference.',
 'Rolling admissions — location preference fills up fast. Online option available but in-person gives far better lab access. JHU brand is a solid signal for engineering-track college apps.',
 'info',
 ARRAY['JHU','Johns Hopkins','Engineering Design','Residential','Paid','Rolling Admissions','3-Week','Design Challenge'],
 22),

-- 23 — JHU EEI 6-week Research Experience
('Johns Hopkins EEI — 6-Week Research Experience',
 'Johns Hopkins University — Whiting School of Engineering',
 'Computer Science & Engineering', 'open', 2, 'Competitive',
 4, 'Very High', 'In-Person', 'Paid',
 '6 weeks (Baltimore, MD)',
 'Rising 11th–12th Graders',
 'https://ei.jhu.edu/',
 'TBD — check website for 2027 dates',
 NULL,
 'Extended 6-week research experience through JHU Engineering Innovation. Students work alongside faculty and graduate students on longer-form engineering research projects — significantly deeper than the standard 3-week course.
Stronger college application signal due to the research component and extended commitment.
Verify exact program structure and 2027 application window directly at ei.jhu.edu.',
 'Confirm 2027 availability at https://ei.jhu.edu/ — the 6-week format provides far more research depth than the 3-week course and is worth prioritizing if offered.',
 'info',
 ARRAY['JHU','Johns Hopkins','Research','6-Week','Residential','Paid','Engineering','Competitive'],
 23),

-- 24 — Embry-Riddle Aerospace Camp (refund deadline Feb 1, 2027)
('Embry-Riddle Summer Camp — Aerospace Engineering',
 'Embry-Riddle Aeronautical University',
 'General STEM', 'open', 4, 'Accessible (rolling, space-based)',
 2, 'Moderate', 'In-Person', 'Paid',
 '1 week (Daytona Beach FL or Prescott AZ)',
 'Rising 9th–12th Graders',
 'https://summercamps.erau.edu/',
 'Rolling — full-refund deadline: February 1, 2027',
 '2027-02-01',
 'Embry-Riddle Aeronautical University''s summer camp covering flight principles, aerodynamics, and aircraft design. ERAU is the top-ranked aeronautical university in the US.
Hands-on labs and flight simulators at a dedicated aviation campus. Cost: ~$1,500–$2,500 depending on session and housing.
Registration is already open for summer 2027. Full refund if cancelled before February 1, 2027.',
 'Registration open now — full-refund cancellation deadline is February 1, 2027. Register to hold a spot and cancel by Feb 1 if plans change. Campus options: Daytona Beach FL or Prescott AZ.',
 'deadline',
 ARRAY['Embry-Riddle','ERAU','Aerospace','Aviation','Aerodynamics','In-Person','Paid','Accessible'],
 24),

-- 25 — Embry-Riddle Rocket Propulsion Camp (refund deadline Feb 1, 2027)
('Embry-Riddle Summer Camp — Rocket Propulsion',
 'Embry-Riddle Aeronautical University',
 'General STEM', 'open', 4, 'Accessible (rolling, space-based)',
 2, 'Moderate', 'In-Person', 'Paid',
 '1 week (Daytona Beach FL or Prescott AZ)',
 'Rising 9th–12th Graders',
 'https://summercamps.erau.edu/',
 'Rolling — full-refund deadline: February 1, 2027',
 '2027-02-01',
 'ERAU''s Rocket Propulsion camp covers rocket design, propellant chemistry, thrust, and trajectory. Students design and launch model rockets.
Strong alignment with physics and engineering background. Hands-on and project-based.
Registration open for summer 2027. Full refund before February 1, 2027.',
 'Registration open now — full-refund deadline February 1, 2027. Register early to secure a spot. Part of ERAU''s broader summer camp program at summercamps.erau.edu.',
 'deadline',
 ARRAY['Embry-Riddle','ERAU','Rocketry','Rocket Propulsion','Physics','In-Person','Paid','Accessible','Model Rockets'],
 25),

-- 26 — Embry-Riddle Drone & Robotics Camp (refund deadline Feb 1, 2027)
('Embry-Riddle Summer Camp — Drone & Robotics',
 'Embry-Riddle Aeronautical University',
 'Computer Science & Engineering', 'open', 4, 'Accessible (rolling, space-based)',
 2, 'Moderate', 'In-Person', 'Paid',
 '1 week (Daytona Beach FL or Prescott AZ)',
 'Rising 9th–12th Graders',
 'https://summercamps.erau.edu/',
 'Rolling — full-refund deadline: February 1, 2027',
 '2027-02-01',
 'ERAU''s Drone and Robotics camp covers autonomous systems, UAV programming, navigation, sensors, and control systems. Students program and fly drones.
Best alignment with robotics background of all three ERAU tracks.
Registration open for summer 2027. Full refund before February 1, 2027.',
 'Most relevant ERAU track given robotics background. Registration open now — full-refund deadline February 1, 2027. Pairs well with FRC competition experience.',
 'deadline',
 ARRAY['Embry-Riddle','ERAU','Drones','UAV','Robotics','Autonomous','Programming','In-Person','Paid','Accessible'],
 26),

-- 27 — Notre Dame IEP (rolling, ~March 2027)
('Notre Dame Introduction to Engineering Program (IEP)',
 'University of Notre Dame',
 'Computer Science & Engineering', 'open', 3, 'Moderately Competitive',
 3, 'High', 'In-Person', 'Paid',
 '2 weeks residential (Notre Dame, IN)',
 'Rising Seniors (entering 12th grade)',
 'https://precollege.nd.edu/summer-programs/introduction-to-engineering/',
 'Rolling (~March–April 2027)',
 '2027-03-15',
 'University of Notre Dame''s 2-week residential engineering program for rising seniors. Students complete an open-ended design project covering the full engineering design process — from problem definition through prototyping and testing.
Covers mechanical, electrical, and software fundamentals. Small cohort creates strong mentorship.
Cost: ~$3,500–$4,500 residential. Limited need-based aid. Notre Dame brand carries strong weight for engineering-track applicants.',
 'Rising seniors only (entering 12th grade fall 2027). Residential at Notre Dame. Rolling admissions typically closes March–April — apply early.',
 'info',
 ARRAY['Notre Dame','IEP','Engineering Design','Residential','Paid','Rising Seniors','Prototype','Indiana'],
 27)

ON CONFLICT (name) DO NOTHING;
