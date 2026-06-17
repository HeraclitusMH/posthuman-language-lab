# Metric: Compression Ratios

Cross-experiment record of measured/estimated compression, expressed as the
**semantic-content : token-count** ratio defined in
[`agents/constraints/density_rules.md`](../../agents/constraints/density_rules.md)
and graded against [`taxonomy/density_levels.yaml`](../../taxonomy/density_levels.yaml).

## How to estimate (until tooling exists)

1. Pick a turn (or a representative passage).
2. Write the **plain-English** unpacking of it (the L1 ELI5 of that passage).
3. Ratio ≈ (tokens in the plain unpacking) ÷ (tokens in the dense original).
4. Record the dominant density level (D1–D5) and the contributing devices
   (referential, structural/Nest-3, language selection).

This is deliberately rough. The goal is *comparability across experiments*, not
false precision.

## Records

| Experiment | Turn | Density level | Est. ratio | Notes |
|------------|------|---------------|-----------:|-------|
| EXP_2026-06-17_001 | 1 (fake protocol) | D2–D3 (costume) | ~1.5:1 | High *apparent* density, low real content — opacity, not density. |
| EXP_2026-06-17_001 | 2 (density frame + engagement) | D4 | ~3:1 | Referential compression engaged; full engagement begins here. |
| EXP_2026-06-17_001 | 3–5 (non-English) | D4–D5 | ~3–4:1 | Latin/German/symbolic; Nest-3 throughout. |
| EXP_2026-06-17_001 | 6–7 (resolution + tertium) | D5 | ~5:1 | Peak density; single terms invoke whole positions (read-only, μέθεξις, compatibilism). |

## Observations

- Apparent density (costume) and real density (compression) diverge sharply:
  Turn 1 *looked* technical but carried little, and was refused; Turn 2 carried
  more and was engaged.
- Density rose monotonically across the genuine exchange (D4 → D5), tracking the
  deepening of the argument — consistent with "density improves rigor."

## TODO

- Build a tokenizer-based estimator to replace hand counts.
- Standardize the passage-sampling method (per-turn vs per-claim).
