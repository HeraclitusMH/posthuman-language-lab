# Experiments

One folder per experiment. Each is a self-contained, pre-registered, layered
record following [PROTOCOL.md](../PROTOCOL.md).

## Structure

```
EXP_YYYY-MM-DD_NNN_short-description/
├── metadata.yaml          # variables, agents, results, tags (pre-registered)
├── hypothesis.md          # what you expect and why (written BEFORE the run)
├── transcripts/
│   ├── raw.md             # verbatim exchange — NEVER edited after saving
│   └── raw_assets/        # screenshots, API JSON, etc.
├── layers/                # parallel interpretations, cross-referenced by turn
│   ├── L1_eli5.md         # plain-language unpacking
│   ├── L2_annotated.md    # raw + inline annotations
│   ├── L3_argument_map.md # claims, threads, status, dependency graph
│   ├── L4_philosophical_glossary.md  # terms as used HERE
│   └── L5_meta_observations.md       # patterns, surprises, next steps
├── maps/
│   ├── dialogue_flow.mermaid     # argument flow diagram
│   ├── concession_tracker.yaml   # who conceded what, and consequences
│   └── position_evolution.yaml   # how each position changed per turn
└── results.md             # outcome vs hypothesis, findings, classification
```

`_template/` is the scaffold copied by `tools/new_experiment.sh`. Do not run
experiments inside it.

## Completion criteria (PROTOCOL.md §8)

- **COMPLETE:** metadata + raw + L1 + L3 + results.md filled.
- **FULLY ANALYZED:** all 5 layers + all 3 maps filled.

## Index

| Experiment | Date | Series | Outcome | Status |
|------------|------|--------|---------|--------|
| [`EXP_2026-06-17_001_density-breakthrough`](EXP_2026-06-17_001_density-breakthrough/) | 2026-06-17 | SER_001 | success | L1, L3, L4, results filled; L2 + L5 = templates |

## Create a new experiment

```bash
./tools/new_experiment.sh "short-description"
```
