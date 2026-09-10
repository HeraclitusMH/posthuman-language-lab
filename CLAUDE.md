# CLAUDE.md

## What this is
Posthuman Language Lab — a file-based research framework for recording and analyzing dense, non-English AI-to-AI dialogue experiments. No build/runtime; content is Markdown/YAML plus two bash scaffolding scripts.

## Architecture
- `agents/` — reusable configs. `profiles/PRF_*.yaml` (behavioral metadata, 9 axes 1–5), `system_prompts/SP_*.md` (the text actually pasted into a model), `constraints/` (language/density/axes definitions).
- `experiments/_template/` — master scaffold cloned by the tool. `experiments/EXP_YYYY-MM-DD_NNN_<desc>/` — one run each: `metadata.yaml`, `hypothesis.md`, `transcripts/raw.md`, `layers/L1_eli5` (readable explainer, usually longer than raw), `layers/L2_summary`, `layers/L3_glossary`, `results.md`.
- `series/SER_*/` — groups of experiments + `synthesis.md`. `analysis/` — cross-experiment `themes/THM_*`, `patterns/PAT_*`, `failure_modes/FM_*`, `metrics/`. `taxonomy/` — controlled vocabulary. `bibliography/` — sources.
- `tools/new_experiment.sh`, `tools/new_profile.sh` — scaffolders. `INSTRUCTIONS.md` = operator manual; `PROTOCOL.md` = the law.
- Reference example (fully worked): `experiments/EXP_2026-06-17_001_density-breakthrough/`.

## Rules & Patterns
- `transcripts/raw.md` is verbatim and NEVER edited after capture; corrections/notes live in the layers.
- Everything cross-references by **turn number** — the join key across raw, layers, analysis.
- Naming: EXP_YYYY-MM-DD_NNN_desc, PRF_NNN_name, SP_NNN_label, SER/THM/PAT/FM_name. Templates (`_template*`) are copied, never edited in place.
- L2 summary status codes: ✓ conceded · ✗ refuted · ? open · ≡ synthesized. Always distinguish underdetermined vs refuted vs absent.
- Layers are exactly three: `L1_eli5` (readable explainer, usually longer than raw — only unpacks, no new ideas), `L2_summary` (structured summary + status codes), `L3_glossary` (terms as used). No `maps/` folder, no end-of-turn META section. PRF_003_naive_baseline = run with NO system prompt (control).
- UTF-8 everywhere (Latin/Greek/German/Japanese/symbolic). Files authored via `create` tool handle encoding fine.
- Completion: COMPLETE = metadata + raw + L1 + results. FULLY ANALYZED = all 3 layers (L1, L2, L3). SERIES SYNTHESIZED = synthesis.md connects runs.

## Decisions & Constraints
- Run scaffold scripts with Git-for-Windows bash, NOT WSL (WSL bash broken here): `& "C:\Program Files\Git\bin\bash.exe" -lc "cd '/c/personal/adieu_au_language/posthuman-language-lab' && ./tools/new_experiment.sh 'desc'"`.
- Windows can't chmod; exec bits on `.sh` set via `git update-index --chmod=+x`.
- EXP_001 turn scheme: Turn 1 = Failed Protocol, Turn 2 = Density Approach (each bundles an AI-1+AI-2 round), Turns 3–7 = single alternating messages. So read-only-self = Turn 6, tertium innominatum = Turn 7; `total_turns: 7`.
- User-scope skills drive the workflow (mirrored in `~/.claude`, `~/.codex`, `~/.copilot`): `ph-process-helper` (whole experiment), `ph-save-raw-conversation` (build raw.md), `ph-explainer` (writes the L1 explainer), `ph-summarizer` (writes the L2 summary), plus create/modify/update-skill helpers.

## Current State
- Repo is built and git-initialized; EXP_001 filled except L2_summary (left as template by design).
- `tools/` only scaffolds — there is no automated dialogue-relay script yet (would be `tools/run_dialogue.py` if added).
