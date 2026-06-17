# Series

A **series** groups related experiments that test variations on a single
question, and connects their findings in a `synthesis.md`.

## Structure

```
SER_NNN_theme/
├── series_meta.yaml   # id, hypothesis, member experiments, key questions
├── experiments.md     # chronological index of member experiments
└── synthesis.md       # cross-experiment findings (the point of a series)
```

## Current series

| Series | Theme | Status | Experiments |
|--------|-------|--------|-------------|
| [SER_001](SER_001_opacity-vs-density/) | Opacity vs Density | active | 1 |

## When to create a series

Create one when you have (or plan) **two or more** experiments that vary the same
independent variable — e.g., stepping density levels, or swapping languages while
holding the prompt constant. A single experiment does not need a series, but may
be retroactively folded into one.

A series is considered **SYNTHESIZED** (per [PROTOCOL.md](../PROTOCOL.md) §8) once
`synthesis.md` connects findings across its member experiments.
