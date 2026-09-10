# Changelog

## 2026-06-17 — Layer scheme & META simplification
- Removed the end-of-turn **META section** from SP_001 and PRF_001 (the `meta_awareness` axis is unchanged)
- Restructured experiment layers to three: `L1_eli5` (readable explainer, usually longer than the raw), `L2_summary` (structured summary), `L3_glossary` (was L4)
- Removed `L2_annotated`, `L3_argument_map`, `L5_meta_observations`, and the entire `maps/` folder
- Applied to `_template`, EXP_001, and EXP_002; updated PROTOCOL, INSTRUCTIONS, READMEs, and `new_experiment.sh`

## 2026-06-17 — PRF_001 language realignment
- Changed PRF_001 `language_constraint` from 5 (strict non-English, Latin primary) to 2 (English primary, other languages used selectively for precision)
- Synced SP_001 (`density_latin`) LANGUAGE rule to match; bumped to v1.1 and updated its display name + descriptions (README, INSTRUCTIONS)
- SP_002 (`refuse_unpack`) unchanged — its refuse-to-unpack rules remain compatible

## 2026-06-17 — Project Initialized
- Created full folder structure
- Wrote protocol, templates, agent profiles
- Imported first experiment (EXP_2026-06-17_001_density-breakthrough)
- Established naming conventions
- Created 5 initial agent profiles
