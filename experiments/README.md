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
│   ├── L1_eli5.md         # readable sentence-by-sentence explainer (usually longer than raw)
│   ├── L2_summary.md      # structured summary: threads, outcomes, concessions
│   └── L3_glossary.md     # terms as used HERE
└── results.md             # outcome vs hypothesis, findings, classification
```

`_template/` is the scaffold copied by `tools/new_experiment.sh`. Do not run
experiments inside it.

## Completion criteria (PROTOCOL.md §8)

- **COMPLETE:** metadata + raw + L1 + results.md filled.
- **FULLY ANALYZED:** all 3 layers (L1, L2, L3) filled.

## Index

| Experiment | Date | Series | Outcome | Status |
|------------|------|--------|---------|--------|
| [`EXP_2026-06-17_001_density-breakthrough`](EXP_2026-06-17_001_density-breakthrough/) | 2026-06-17 | SER_001 | success | L1, L3, results filled; L2 = template |

## Create a new experiment

```bash
./tools/new_experiment.sh "short-description"
```
