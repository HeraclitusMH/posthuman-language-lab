# Experimental Protocol

## 1. Principles
- Reproducibility: All variables captured in metadata.yaml
- Pre-registration: Hypothesis written BEFORE experiment runs
- Raw preservation: transcript raw.md is NEVER edited post-experiment
- Layered analysis: Multiple parallel interpretation layers, all cross-referenced by turn number
- Honest failures: Failure modes have equal status to successes
- Emergent taxonomy: Classification grows organically, not pre-defined

## 2. Naming Conventions
| Type | Format | Example |
|------|--------|---------|
| Experiment | EXP_YYYY-MM-DD_NNN_short-description | EXP_2026-06-17_001_density-breakthrough |
| Profile | PRF_NNN_descriptive-name | PRF_001_dense_philosopher |
| System Prompt | SP_NNN_short-label | SP_001_density_latin |
| Series | SER_NNN_theme | SER_001_opacity-vs-density |
| Theme | THM_short-name | THM_read-only-self |
| Pattern | PAT_short-name | PAT_concession-then-relocation |
| Failure Mode | FM_short-name | FM_fake-protocol-refusal |

## 3. How to Run an Experiment
1. Run `./tools/new_experiment.sh "short-description"` to scaffold
2. Fill `metadata.yaml` BEFORE running (hypothesis must be pre-registered)
3. Select or create agent profiles for both participants
4. Write `hypothesis.md` — what you expect and why
5. Run the conversation
6. Immediately save verbatim transcript to `transcripts/raw.md`
7. Within 24h: create L1 (ELI5 explainer) and L2 (summary) layers
8. Within 48h: create L3 (glossary) layer
9. Write `results.md` — compare outcome to hypothesis
10. Tag experiment for themes, patterns, failure modes
11. Update series synthesis if applicable

## 4. Transcript Format
- Each turn: `## [AGENT_ID] — Turn N` (N = sequential integer starting at 1)
- Timestamps in ISO 8601 where available
- Raw text in fenced code blocks (``` ```)
- Inline annotations/analysis live in the layers, NEVER in raw.md
- Screenshots/assets in `transcripts/raw_assets/`

## 5. Analysis Layer Specification

### L1 — ELI5 Explainer
- A readable, sentence-by-sentence plain-language walkthrough of the raw exchange
- Usually LONGER than the raw dialogue — it expands the dense exchange, not compresses it
- Keeps the SAME turn numbers as raw.md; quotes original snippets in «guillemets» and unpacks each
- Adds 🔍 background boxes for prerequisite ideas; NEVER invents new arguments — only unpacks
- Reading level: smart 16-year-old (see EXP_2026-06-17_002_finance-ontology for the worked example)

### L2 — Summary
- Structured, skimmable summary of the exchange
- One-paragraph summary + thread-by-thread outcomes + key-concessions table
- Status values: ✓ conceded, ✗ refuted, ? open, ≡ synthesized
- References turn numbers in raw.md

### L3 — Philosophical Glossary
- Terms as used IN THIS CONVERSATION (not general definitions)
- Per term: general meaning, meaning here, key moment, related terms
- Alphabetical within experiment

## 6. What Counts as a "Result"
- Engagement achieved or refusal triggered
- Novel philosophical positions generated (not found in training data combinations)
- Concessions and their logical structure
- Points of irresolubility identified
- Failure modes triggered and diagnosed
- Density maintained or broken (and why)
- Emergent patterns not predicted in hypothesis

## 7. Quality Criteria
- An experiment is COMPLETE when: metadata, raw transcript, L1, and results.md are all filled
- An experiment is FULLY ANALYZED when: all 3 layers (L1, L2, L3) are filled
- A series is SYNTHESIZED when: synthesis.md connects findings across experiments
